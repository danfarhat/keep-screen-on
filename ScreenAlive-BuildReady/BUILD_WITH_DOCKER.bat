@echo off
echo ==========================================
echo Screen Alive - Docker Build Script
echo ==========================================
echo.

REM Check if Docker is installed
docker --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Docker is not installed or not in PATH
    echo Please install Docker Desktop from: https://www.docker.com/products/docker-desktop
    pause
    exit /b 1
)

echo Docker found
echo.
echo Building Docker image with Android SDK...
echo This will take several minutes on first run...
echo.

REM Build the Docker image
docker build -t screenalive-builder .

if errorlevel 1 (
    echo.
    echo ERROR: Docker build failed
    pause
    exit /b 1
)

echo.
echo Running build container...
echo.

REM Run the container to build APK
docker run --rm -v "%CD%\app\build\outputs:/app/app/build/outputs" screenalive-builder

if errorlevel 1 (
    echo.
    echo ERROR: Build failed
    pause
    exit /b 1
)

echo.
echo ==========================================
echo BUILD SUCCESSFUL!
echo ==========================================
echo.
if exist "app\build\outputs\apk\release\app-release-unsigned.apk" (
    echo APK Location: app\build\outputs\apk\release\app-release-unsigned.apk
    echo.
    echo You can install this APK on your Android device.
    echo Note: You may need to enable "Unknown sources" in device settings.
) else (
    echo Check app\build\outputs\apk\release\ for the APK file
)
echo.
pause
