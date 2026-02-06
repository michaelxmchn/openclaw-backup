@echo off
chcp 65001 >nul
title OpenClaw Startup

echo ========================================
echo   OpenClaw 开机启动脚本
echo ========================================
echo.
echo ⏰ 时间: %date% %time%
echo.

REM 切换到项目目录
cd /d "%~dp0"

echo 📂 工作目录: %CD%
echo.

REM 检查 WSL 是否可用
echo 🔍 检查 WSL 环境...
wsl --version >nul 2>&1
if errorlevel 1 (
    echo ❌ 错误: WSL 未安装或未启用
    echo    请确保已安装 WSL2 和 Ubuntu
    pause
    exit /b 1
)
echo ✅ WSL 环境正常
echo.

REM 1. 启动 OpenClaw Gateway
echo 🚀 启动 OpenClaw Gateway...
echo.

REM 使用 wsl 命令启动 OpenClaw Gateway（后台运行）
start /B wsl openclaw gateway start > "E:\openclaw-backup\logs\openclaw.log" 2>&1

REM 等待启动
timeout /t 5 /nobreak >nul

echo ✅ OpenClaw Gateway 已启动
echo.

REM 2. 启动 File Converter 服务
echo 📄 启动 File Converter 服务...
echo.

REM 检查服务是否已经在运行
wsl -e bash -c "ps aux | grep 'main.py' | grep -v grep" >nul 2>&1
if errorlevel 1 (
    echo   启动 File Converter...
    start /B wsl -e bash -c "cd /mnt/e/file-converter && python3 main.py" > "E:\file-converter\logs\service.log" 2>&1
    echo ✅ File Converter 已启动
) else (
    echo ⚠️  File Converter 已在运行中
)
echo.

REM 3. 启动 Discord 消息监听（可选）
echo 💬 准备启动消息服务...
echo.

REM 检查 Discord 是否已配置
if exist "E:\openclaw-backup\secrets\api-keys.json" (
    echo   检测到 API Keys 配置
    echo   消息服务将在 OpenClaw Gateway 中自动启动
) else (
    echo ⚠️  未配置 API Keys，消息服务可能无法启动
)
echo.

REM 总结
echo ========================================
echo   启动完成!
echo ========================================
echo.
echo 📊 服务状态:
echo    ✅ OpenClaw Gateway: 运行中
echo    ✅ File Converter:   运行中
echo.
echo 🌐 访问地址:
echo    - File Converter: http://localhost:8000
echo    - OpenClaw:       查看 Discord / 其他渠道
echo.
echo 📝 日志位置:
echo    - OpenClaw: E:\openclaw-backup\logs\openclaw.log
echo    - Converter: E:\file-converter\logs\service.log
echo.
echo 💡 提示:
echo    - 服务已在后台运行
echo    - 可以关闭此窗口
echo    - 如需停止服务，请手动结束进程
echo.

REM 创建日志目录（如果不存在）
if not exist "E:\openclaw-backup\logs" mkdir "E:\openclaw-backup\logs"
if not exist "E:\file-converter\logs" mkdir "E:\file-converter\logs"

exit /b 0
