@echo off
chcp 65001 >nul
title Stop Services

echo ========================================
echo   停止所有服务
echo ========================================
echo.

REM 停止 File Converter
echo 🛑 停止 File Converter...
wsl -e bash -c "pkill -f 'python3 main.py'" >nul 2>&1
echo ✅ 已停止 File Converter

REM 停止 OpenClaw Gateway
echo 🛑 停止 OpenClaw Gateway...
wsl openclaw gateway stop >nul 2>&1
echo ✅ 已停止 OpenClaw Gateway

echo.
echo ========================================
echo   所有服务已停止
echo ========================================
echo.

pause
