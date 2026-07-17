@echo off
setlocal EnableDelayedExpansion

REM ============================
REM Nombre: folders.bat
REM Version: 0.1.0
REM Autor: Steven Torres / PyStarter
REM Descripcion:
REM Crea la estructura de carpetas
REM para proyectos Python profesionales
REM ============================

echo.
echo ======================================
echo      PyStarter - Crear Carpetas
echo ======================================
echo.

REM Solicitar ruta del proyecto
set /p PROJECT_PATH=Ingrese la ruta completa del proyecto: 

if "%PROJECT_PATH%"=="" (
    echo [ERROR] Debe ingresar una ruta valida.
    pause
    exit /b 1
)

REM Crear carpeta principal si no existe
if not exist "%PROJECT_PATH%" (
    mkdir "%PROJECT_PATH%"
    echo [OK] Carpeta principal creada.
) else (
    echo [INFO] La carpeta principal ya existe.
)

cd /d "%PROJECT_PATH%"

echo.
echo Creando estructura de carpetas...
echo.

for %%D in (
    app
    config
    core
    database
    database\migrations
    models
    services
    services\youtube
    services\google
    services\reddit
    services\tiktok
    analytics
    scripts
    dashboard
    docs
    tests
    logs
    reports
    installer
    utils
    assets
    assets\icons
    assets\images
    assets\logo
    data
    data\raw
    data\processed
) do (
    if not exist "%%D" (
        mkdir "%%D"
        echo [OK] %%D
    ) else (
        echo [EXISTE] %%D
    )
)

echo.
echo ======================================
echo   Estructura creada correctamente
echo ======================================
echo.

pause
exit /b 0