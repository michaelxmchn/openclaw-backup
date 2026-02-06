@echo off
chcp 65001 >nul
echo ========================================
echo   OpenClaw - 一键恢复系统
echo ========================================
echo.

REM 切换到备份目录
cd /d "%~dp0"

echo 📂 备份目录: %CD%
echo.

REM 检查是否是 git 仓库
if not exist ".git" (
    echo ❌ 错误: 不是 Git 仓库，无法恢复
    echo.
    pause
    exit /b 1
)

echo 🔄 正在拉取最新代码...
git fetch origin
git reset --hard origin/master

if errorlevel 1 (
    echo ⚠️  拉取失败，尝试使用本地 master 分支...
    git reset --hard origin/main
    if errorlevel 1 (
        echo ❌ 恢复失败，请检查网络连接
        pause
        exit /b 1
    )
)

echo.
echo ✅ 代码已恢复到最新提交!
echo.

REM 恢复 OpenClaw 配置
set SOURCE=%CD%\openclaw-config
set TARGET=%USERPROFILE%\.openclaw

echo 📊 恢复 OpenClaw 配置...
echo.

if not exist "%SOURCE%" (
    echo ❌ 错误: 未找到备份配置文件
    echo    期望位置: %SOURCE%
    pause
    exit /b 1
)

REM 复制配置文件
echo   恢复 openclaw.json...
copy "%SOURCE%\openclaw.json" "%TARGET%\openclaw.json" >nul 2>&1

echo   恢复 agents/...
xcopy "%SOURCE%\agents" "%TARGET%\agents\" /E /I /Q /Y >nul 2>&1

echo   恢复 canvas/...
xcopy "%SOURCE%\canvas" "%TARGET%\canvas\" /E /I /Q /Y >nul 2>&1

echo   恢复 completions/...
xcopy "%SOURCE%\completions" "%TARGET%\completions\" /E /I /Q /Y >nul 2>&1

echo   恢复 cron/...
xcopy "%SOURCE%\cron" "%TARGET%\cron\" /E /I /Q /Y >nul 2>&1

echo   恢复 devices/...
xcopy "%SOURCE%\devices" "%TARGET%\devices\" /E /I /Q /Y >nul 2>&1

echo   恢复 workspace/...
xcopy "%SOURCE%\workspace" "%TARGET%\workspace\" /E /I /Q /Y >nul 2>&1

echo.
echo ✅ OpenClaw 配置已恢复到: %TARGET%
echo.

REM 检查 API Keys 是否已配置
if exist "secrets\api-keys.json" (
    echo 🔐 检测到 API Keys 配置
    echo   请运行: python secrets_manager.py apply
    echo   以应用敏感配置
    echo.
)

echo ========================================
echo   恢复完成!
echo ========================================
echo.

echo 💡 下一步:
echo    1. 配置 API Keys (如尚未配置):
echo       python secrets_manager.py init
echo    2. 应用 API Keys:
echo       python secrets_manager.py apply
echo    3. 重启 OpenClaw 服务
echo.

echo ⚠️  重要提示:
echo    - 敏感配置 (API Keys) 保存在 E:\openclaw-backup\secrets\
echo    - 这些文件不会自动恢复，需要手动配置
echo    - 请确保已备份 API Keys
echo.

pause
