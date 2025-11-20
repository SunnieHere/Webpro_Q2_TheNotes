@echo off
setlocal enabledelayedexpansion


if "%TOMCAT_PATH%"=="" set TOMCAT_PATH=C:\xampp\tomcat
set PROJECT_NAME=TheNote
set MYSQL_DRIVER=jdbc-api-1.4.jar


echo.
echo Running driver downloader...
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%SOURCE_DIR%download_sqlite_driver.ps1"
if errorlevel 1 (
    echo.
    echo [ERROR] Driver download failed. Exiting.
    echo.
    pause
    exit /b 1
)

echo Using TOMCAT_PATH=%TOMCAT_PATH%


set DEPLOY_ROOT=%TOMCAT_PATH%\webapps\%PROJECT_NAME%

echo Copying JSP and static files...


xcopy "%~dp0" "%DEPLOY_ROOT%\" /E /Y /I >nul

echo Static files copied successfully.


where javac >nul 2>&1
if errorlevel 1 (
    echo [ERROR] javac not found. Please install JDK and add javac to PATH.
    pause
    exit /b 1
)


set CLASSES_DIR=%TOMCAT_PATH%\webapps\%PROJECT_NAME%\WEB-INF\classes
set LIB_DIR=%TOMCAT_PATH%\webapps\%PROJECT_NAME%\WEB-INF\lib


set CLASSPATH=.;%TOMCAT_PATH%\lib\servlet-api.jar;%LIB_DIR%\%MYSQL_DRIVER%


set SOURCE_ROOT=%~dp0WEB-INF\classes
set JAVA_FILES=

echo Compiling Java sources...


FOR /R "%SOURCE_ROOT%" %%i IN (*.java) DO (
    set JAVA_FILES=!JAVA_FILES! "%%i"
)



javac -encoding UTF-8 -d "%CLASSES_DIR%" %JAVA_FILES%
if errorlevel 1 (
    echo [ERROR] Compilation failed. Check your file paths and code syntax.
    pause
    exit /b 1
)
echo Compilation succeeded.


if exist "%TOMCAT_PATH%\bin\shutdown.bat" (
    echo Restarting Tomcat...
    
    
    "%TOMCAT_PATH%\bin\shutdown.bat"
    
    timeout /t 2 >nul
    
    
    "%TOMCAT_PATH%\bin\startup.bat"
    
    echo Tomcat restarted.
) else (
    echo Could not find shutdown.bat - please restart Tomcat manually.
)

echo Done.
pause