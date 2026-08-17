@echo off
title Custody App - APK Builder
color 0A
setlocal EnableExtensions
cd /d "%~dp0"

echo.
echo ============================================
echo        CUSTODY APP - APK BUILDER
echo ============================================
echo.

echo [CHECK] Node.js...
where node
if errorlevel 1 (
    echo ERROR: Node.js is not installed or not in PATH.
    goto END
)

echo.
echo [CHECK] npm...
where npm
if errorlevel 1 (
    echo ERROR: npm is not available.
    goto END
)

echo.
echo [CHECK] Java...
echo The Java found in PATH may be Java 8.
echo Android Gradle Plugin 8.2.1 requires JDK 17.
echo.

REM Prefer Android Studio's bundled JDK 17 (JBR).
set "ANDROID_STUDIO_JBR=C:\Program Files\Android\Android Studio\jbr"
if exist "%ANDROID_STUDIO_JBR%\bin\java.exe" goto USE_JBR

set "ANDROID_STUDIO_JBR=C:\Program Files\Android\Android Studio\jre"
if exist "%ANDROID_STUDIO_JBR%\bin\java.exe" goto USE_JBR

REM Try common JDK 17 installations.
for /d %%D in ("C:\Program Files\Java\jdk-17*" "C:\Program Files\Eclipse Adoptium\jdk-17*" "C:\Program Files\Microsoft\jdk-17*") do (
    if exist "%%~D\bin\java.exe" (
        set "ANDROID_STUDIO_JBR=%%~D"
        goto USE_JBR
    )
)

echo.
echo ERROR: JDK 17 was not found.
echo.
echo Your current Java appears to be Java 8:
where java
echo.
echo Please install Android Studio, then run this file again.
echo Android Studio normally includes the required JDK.
goto END

:USE_JBR
set "JAVA_HOME=%ANDROID_STUDIO_JBR%"
set "PATH=%JAVA_HOME%\bin;%PATH%"

echo Using JDK:
echo %JAVA_HOME%
echo.
java -version
if errorlevel 1 goto END

echo.
echo [1/4] Installing Node packages...
call npm install
if errorlevel 1 goto END

echo.
echo [2/4] Creating Android project if needed...
if not exist "android\gradlew.bat" (
    call npx cap add android
    if errorlevel 1 goto END
) else (
    echo Android project already exists.
)

echo.
echo [3/4] Syncing Android project...
call npx cap sync android
if errorlevel 1 goto END

echo.
echo [4/4] Building Debug APK...
cd android
call gradlew.bat assembleDebug
set "BUILD_RESULT=%errorlevel%"
cd ..

if not "%BUILD_RESULT%"=="0" goto END

echo.
echo ============================================
echo SUCCESS - APK CREATED
echo ============================================
echo.
echo APK:
echo %CD%\android\app\build\outputs\apk\debug\app-debug.apk
echo.

:END
echo.
echo ============================================
echo Press any key to close this window.
echo ============================================
pause >nul
