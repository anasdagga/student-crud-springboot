@echo off
REM Run script for the Student CRUD Spring Boot application (Windows)
REM Usage: double-click run.bat, or run it from cmd/PowerShell

echo ================================================
echo  Starting Student CRUD - Spring Boot Application
echo ================================================

cd /d "%~dp0"

where mvn >nul 2>nul
if %errorlevel% neq 0 (
    echo ERROR: Maven (mvn) is not installed or not in PATH.
    echo Please install Maven, or open the project in an IDE ^(IntelliJ/NetBeans/Eclipse^)
    echo and run the StudentCrudApplication.java file directly.
    pause
    exit /b 1
)

mvn spring-boot:run

echo ================================================
echo  Application stopped.
echo ================================================
pause
