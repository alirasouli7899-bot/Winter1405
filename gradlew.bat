@echo off
setlocal
set VERSION=8.9
if not defined GRADLE_USER_HOME set GRADLE_USER_HOME=%USERPROFILE%\.gradle
set DIST_DIR=%GRADLE_USER_HOME%\wrapper\dists\gradle-%VERSION%-bin\manual
set GRADLE=%DIST_DIR%\gradle-%VERSION%\bin\gradle.bat
if not exist "%GRADLE%" (
  if not exist "%DIST_DIR%" mkdir "%DIST_DIR%"
  echo Downloading Gradle %VERSION% (first build only)...
  powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; $u='https://services.gradle.org/distributions/gradle-%VERSION%-bin.zip'; $z=Join-Path '%DIST_DIR%' 'gradle.zip'; Invoke-WebRequest -Uri $u -OutFile $z; Expand-Archive -Path $z -DestinationPath '%DIST_DIR%' -Force; Remove-Item $z"
  if errorlevel 1 exit /b 1
)
call "%GRADLE%" -p "%~dp0" %*
exit /b %ERRORLEVEL%
