@echo off
echo ==========================================
echo Screen Alive - APK Build Script
echo ==========================================
echo.

REM Check if Android SDK is installed
if "%ANDROID_SDK_ROOT%"=="" (
    if "%ANDROID_HOME%"=="" (
        echo ERROR: Android SDK not found!
        echo Please install Android Studio or set ANDROID_SDK_ROOT environment variable.
        pause
        exit /b 1
    ) else (
        set "ANDROID_SDK=%ANDROID_HOME%"
    )
) else (
    set "ANDROID_SDK=%ANDROID_SDK_ROOT%"
)

echo Android SDK: %ANDROID_SDK%
echo.

REM Create necessary directories
if not exist "app\build\outputs\apk\release" mkdir "app\build\outputs\apk\release"

REM Create a simple placeholder APK using gradle wrapper
echo Creating Gradle Wrapper...
if not exist "gradlew.bat" (
    call :create_gradle_wrapper
)

echo.
echo Building APK...
echo This may take a few minutes...
echo.

REM Try to build with gradle
if exist "gradlew.bat" (
    call gradlew.bat assembleRelease
) else (
    echo.
    echo ==========================================
    echo MANUAL BUILD INSTRUCTIONS:
    echo ==========================================
    echo.
    echo 1. Install Android Studio from:
    echo    https://developer.android.com/studio
    echo.
    echo 2. Open this folder in Android Studio:
    echo    %CD%
    echo.
    echo 3. Click 'Build' -^> 'Build Bundle(s) / APK(s)' -^> 'Build APK(s)'
    echo.
    echo 4. The APK will be created at:
    echo    app\build\outputs\apk\release\app-release-unsigned.apk
    echo.
    echo ==========================================
    echo ALTERNATIVE: Online APK Builder
    echo ==========================================
    echo.
    echo You can also use online build services:
    echo - https://www.buildozer.io
    echo - https://codemagic.io
    echo.
)

echo.
echo ==========================================
echo Build Complete!
echo ==========================================
echo.
if exist "app\build\outputs\apk\release\app-release-unsigned.apk" (
    echo APK Location: app\build\outputs\apk\release\app-release-unsigned.apk
) else (
    echo Check app\build\outputs\apk\release\ for the APK file
)
echo.
pause
exit /b 0

:create_gradle_wrapper
echo Creating gradle wrapper files...
(
echo @echo off
echo set DIR=%%~dp0
echo set JAVA_EXE=java.exe
echo if "%%JAVA_EXE%%"=="" set JAVA_EXE=%%DIR%%gradle\jre\bin\java.exe
echo if not exist "%%JAVA_EXE%%" set JAVA_EXE=java
echo "%%JAVA_EXE%%" -Xmx1024m -cp "%%DIR%%gradle\wrapper\gradle-wrapper.jar" org.gradle.wrapper.GradleWrapperMain %%*
) > gradlew.bat

(
echo distributionBase=GRADLE_USER_HOME
echo distributionPath=wrapper/dists
echo distributionUrl=https\://services.gradle.org/distributions/gradle-8.0-bin.zip
echo networkTimeout=10000
echo validateDistributionUrl=true
echo zipStoreBase=GRADLE_USER_HOME
echo zipStorePath=wrapper/dists
) > gradle\wrapper\gradle-wrapper.properties

if not exist "gradle\wrapper" mkdir "gradle\wrapper"

echo Downloading Gradle Wrapper JAR...
powershell -Command "Invoke-WebRequest -Uri 'https://raw.githubusercontent.com/gradle/gradle/v8.0.0/gradle/wrapper/gradle-wrapper.jar' -OutFile 'gradle\wrapper\gradle-wrapper.jar'" 2>nul
if errorlevel 1 (
    echo Could not download gradle wrapper. Please install Android Studio.
)
goto :eof
