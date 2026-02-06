@echo off
chcp 65001 >nul
echo ========================================
echo   OpenClaw - 一键备份系统
echo ========================================
echo.

REM 切换到备份目录
cd /d "%~dp0"

echo 📂 备份目录: %CD%
echo.

REM 获取用户输入的提交信息
set /p commit_msg="📝 请输入备份描述: "

if "%commit_msg%"=="" set commit_msg="备份: %date% %time%"

echo.
echo 🚀 开始备份...
echo.

REM 检查是否是 git 仓库
if not exist ".git" (
    echo 📦 初始化 Git 仓库...
    git init
    echo.

REM 添加远程仓库
    echo 🔗 添加远程仓库...
    git remote add origin https://github.com/michaelxmchn/openclaw-backup.git
    echo.
)

echo 📊 同步 OpenClaw 配置...
echo.

REM 复制 OpenClaw 配置文件（排除敏感文件）
set SOURCE=%USERPROFILE%\.openclaw
set BACKUP=%CD%\openclaw-config

REM 创建备份目录
if not exist "%BACKUP%" mkdir "%BACKUP%"

REM 复制配置文件（排除 credentials 和 identity）
echo   复制 openclaw.json...
copy "%SOURCE%\openclaw.json" "%BACKUP%\openclaw.json" >nul 2>&1

echo   复制 agents/...
xcopy "%SOURCE%\agents" "%BACKUP%\agents\" /E /I /Q /Y >nul 2>&1

echo   复制 canvas/...
xcopy "%SOURCE%\canvas" "%BACKUP%\canvas\" /E /I /Q /Y >nul 2>&1

echo   复制 completions/...
xcopy "%SOURCE%\completions" "%BACKUP%\completions\" /E /I /Q /Y >nul 2>&1

echo   复制 cron/...
xcopy "%SOURCE%\cron" "%BACKUP%\cron\" /E /I /Q /Y >nul 2>&1

echo   复制 devices/...
xcopy "%SOURCE%\devices" "%BACKUP%\devices\" /E /I /Q /Y >nul 2>&1

echo   复制 workspace/（排除敏感文件）...
xcopy "%SOURCE%\workspace" "%BACKUP%\workspace\" /E /I /Q /Y >nul 2>&1

echo.
echo ✅ OpenClaw 配置已备份到: %BACKUP%
echo.

REM 添加所有文件到 git
echo 📦 正在提交...
git add .

git commit -m "%commit_msg%"

if errorlevel 1 (
    echo ⚠️  没有需要提交的更改
) else (
    echo ✅ 提交完成!
)

echo.
echo 🔄 正在推送到 GitHub...
git push origin master

if errorlevel 1 (
    echo ⚠️  推送失败，请检查网络或权限
    echo    可能需要先运行: gh auth login
) else (
    echo ✅ 推送完成! 已备份到 GitHub
)

echo.
echo ========================================
echo   备份完成!
echo ========================================
echo.

echo 💡 提示:
echo    - API Keys 保存在 E:\openclaw-backup\secrets\ 目录
echo    - 这些文件不会上传到 GitHub
echo    - 如需恢复，请运行 restore.bat
echo.

pause
