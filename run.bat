@echo off
chcp 65001 > nul
echo ================================================
echo    PET SHOP - Deploy Script
echo ================================================
echo.

:: Check Java
java -version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Java chua duoc cai dat! Vui long cai JDK 17+
    pause
    exit /b 1
)

echo [OK] Java da san sang
java -version 2>&1 | findstr "version"

:: Check JAR
set JAR_FILE=target\DO_AN_WEB-1.0.jar
if not exist "%JAR_FILE%" (
    echo [INFO] Chua co JAR, dang build...
    call mvnw.cmd clean package -DskipTests
    if errorlevel 1 (
        echo [ERROR] Build that bai!
        pause
        exit /b 1
    )
)

echo.
echo [OK] JAR file: %JAR_FILE%

:: Create upload directories
if not exist "uploads\images" mkdir uploads\images
if not exist "uploads\users" mkdir uploads\users
if not exist "uploads\products" mkdir uploads\products
if not exist "uploads\categories" mkdir uploads\categories
if not exist "uploads\stores" mkdir uploads\stores
if not exist "uploads\reviews" mkdir uploads\reviews
if not exist "uploads\chats" mkdir uploads\chats

echo [OK] Thu muc uploads da san sang

:: Start application
echo.
echo [INFO] Khoi dong ung dung tai http://localhost:8080
echo [INFO] Nhan Ctrl+C de dung
echo.

java -jar %JAR_FILE%

pause
