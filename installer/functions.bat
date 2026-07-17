@echo off
goto :eof

:: ============================================
:: Función: Mostrar mensaje OK
:: ============================================
:PrintOK
echo [OK] %~1
exit /b

:: ============================================
:: Función: Mostrar ERROR
:: ============================================
:PrintError
echo [ERROR] %~1
exit /b

:: ============================================
:: Función: Mostrar INFO
:: ============================================
:PrintInfo
echo [INFO] %~1
exit /b

:: ============================================
:: Función: Crear carpeta
:: ============================================
:CreateFolder

if not exist "%~1" (
    mkdir "%~1"
    call :PrintOK "Carpeta creada: %~1"
) else (
    echo [EXISTE] %~1
)

exit /b

:: ============================================
:: Función: Copiar archivo
:: ============================================
:CopyTemplate

copy "%~1" "%~2" >nul

if exist "%~2" (
    call :PrintOK "%~nx2"
) else (
    call :PrintError "%~nx2"
)

exit /b