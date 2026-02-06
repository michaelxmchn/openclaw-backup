@echo off
chcp 65001 >nul

echo ========================================
echo   OpenClaw 开机启动设置
echo ========================================
echo.

SET SOURCE="%~dp0start-services.bat"
SET DEST="%appdata%\Microsoft\Windows\Start Menu\Programs\Startup\OpenClaw.lnk"

echo 📁 源文件: %SOURCE%
echo 📁 目标位置: %DEST%
echo.

REM 检查源文件是否存在
if not exist %SOURCE% (
    echo ❌ 错误: 找不到 %SOURCE%
    pause
    exit /b 1
)

REM 删除旧的快捷方式（如果存在）
if exist %DEST% (
    echo 🗑️  删除旧的快捷方式...
    del %DEST%
    echo ✅ 已删除旧快捷方式
)

REM 创建新的快捷方式
echo 🔗 创建开机启动快捷方式...

powershell -Command "$s=(New-Object -COM WScript.Shell).CreateShortcut('%DEST%');$s.TargetPath='cmd.exe';$s.Arguments='/c %SOURCE%';$s.WorkingDirectory='%~dp0';$s.Description='OpenClaw 自动启动';$s.Save()"

if exist %DEST% (
    echo ✅ 快捷方式创建成功!
) else (
    echo ❌ 快捷方式创建失败
    pause
    exit /b 1
)

echo.
echo ========================================
echo   设置完成!
echo ========================================
echo.
echo ✅ OpenClaw 将在开机时自动启动!
echo.
echo 📝 包括:
echo    - OpenClaw Gateway
echo    - File Converter 服务
echo.
echo 💡 其他操作:
echo    - 手动启动: 双击 start-services.bat
echo    - 停止服务: 双击 stop-services.bat
echo    - 移除开机启动: 删除 %DEST%
echo.

pause
