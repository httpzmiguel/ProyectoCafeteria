@echo off
chcp 65001 >nul
cd /d "%~dp0"

set "JAVA_HOME=%USERPROFILE%\.jdk\jdk-25.0.5+8"
if not exist "%JAVA_HOME%\bin\java.exe" (
    echo No se encontro JDK 25 en %JAVA_HOME%
    exit /b 1
)
set "PATH=%JAVA_HOME%\bin;%PATH%"
set "MVN=C:\Tools\apache-maven-3.9.9\bin\mvn.cmd"

if not exist "%MVN%" (
    echo No se encontro Maven en %MVN%
    echo Instala Maven o abre el proyecto con VS Code.
    pause
    exit /b 1
)

"%MVN%" compile exec:java "-Dexec.mainClass=com.cafeteria.ui.CafeConsole"
pause
