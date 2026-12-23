@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"
title FaceFusion 启动器

echo ==========================================
echo   FaceFusion 本地启动器
echo   目录: %CD%
echo ==========================================
echo.

where python >nul 2>nul
if errorlevel 1 (
    echo [错误] 未找到 python，请先安装 Python 3.12 并勾选 Add to PATH。
    echo 下载: https://www.python.org/downloads/release/python-3120/
    pause
    exit /b 1
)

for /f "tokens=2" %%v in ('python --version 2^>^&1') do set PYVER=%%v
echo [信息] Python 版本: %PYVER%
echo [提示] 官方要求 Python 3.12；其他版本可能无法安装 onnxruntime 依赖。
echo.

where ffmpeg >nul 2>nul
if errorlevel 1 (
    echo [警告] PATH 中没有 ffmpeg，音视频读写会失败。
    echo         安装方式: winget install Gyan.FFmpeg   或到 https://ffmpeg.org/download.html 下载后加入 PATH。
    echo.
)

if not exist "facefusion\core.py" (
    echo [错误] 当前目录不是有效的 facefusion 源码目录。
    pause
    exit /b 1
)

echo [1] 安装/更新依赖  (python install.py)
echo [2] 直接运行        (python facefusion.py)
echo [3] 查看命令帮助    (python facefusion.py --help)
echo [0] 退出
echo.
set /p CHOICE=请选择 [0-3]: 

if "%CHOICE%"=="1" (
    python install.py
    echo.
    echo 依赖安装结束，按任意键退出。
    pause
    exit /b 0
)
if "%CHOICE%"=="3" (
    python facefusion.py --help
    pause
    exit /b 0
)
if "%CHOICE%"=="2" (
    python facefusion.py %*
    echo.
    echo 运行结束，按任意键退出。
    pause
    exit /b 0
)
exit /b 0
