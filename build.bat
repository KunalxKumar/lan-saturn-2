@echo off
echo ========================================================
echo Building LAN Saturn Native Executables and Setup Installer
echo ========================================================

echo [1/5] Building React frontend via npx vite build...
call npx vite build
if %ERRORLEVEL% NEQ 0 (
    echo Error: vite build failed!
    exit /b %ERRORLEVEL%
)

echo [2/5] Packaging Native Tray Launcher (LAN-Saturn.exe)...
pyinstaller --noconfirm --onefile --windowed --name LAN-Saturn --icon assets/icon.ico --version-file version_info.txt --hidden-import engineio.async_drivers.threading --add-data "app/templates;app/templates" --add-data "app/static;app/static" --add-data "assets;assets" launcher.py
if %ERRORLEVEL% NEQ 0 (
    echo Error: PyInstaller build for LAN-Saturn.exe failed!
    exit /b %ERRORLEVEL%
)

echo [3/5] Packaging Native GUI Server Manager (LAN-Saturn-ServerManager.exe)...
pyinstaller --noconfirm --onefile --windowed --name LAN-Saturn-ServerManager --icon assets/icon.ico --version-file version_info.txt --hidden-import engineio.async_drivers.threading --add-data "app/templates;app/templates" --add-data "app/static;app/static" --add-data "assets;assets" server_manager.py
if %ERRORLEVEL% NEQ 0 (
    echo Error: PyInstaller build for LAN-Saturn-ServerManager.exe failed!
    exit /b %ERRORLEVEL%
)

echo [4/5] Copying executables to dist-release...
if not exist "dist-release" mkdir "dist-release"
copy /Y "dist\LAN-Saturn.exe" "dist-release\LAN-Saturn.exe"
if %ERRORLEVEL% NEQ 0 (
    echo Error: Failed to copy LAN-Saturn.exe to dist-release!
    exit /b %ERRORLEVEL%
)
copy /Y "dist\LAN-Saturn-ServerManager.exe" "dist-release\LAN-Saturn-ServerManager.exe"
if %ERRORLEVEL% NEQ 0 (
    echo Error: Failed to copy LAN-Saturn-ServerManager.exe to dist-release!
    exit /b %ERRORLEVEL%
)

echo [5/5] Compiling Windows Installer setup package (Inno Setup)...
if exist "%LocalAppData%\Programs\Inno Setup 6\ISCC.exe" (
    "%LocalAppData%\Programs\Inno Setup 6\ISCC.exe" installer.iss
) else if exist "C:\Program Files (x86)\Inno Setup 6\ISCC.exe" (
    "C:\Program Files (x86)\Inno Setup 6\ISCC.exe" installer.iss
) else (
    echo Warning: ISCC.exe not found in standard paths. Skipping installer compilation.
)

echo.
echo ========================================================
echo Build complete!
echo Native Tray App Exe:      dist-release\LAN-Saturn.exe
echo GUI Server Manager Exe:   dist-release\LAN-Saturn-ServerManager.exe
echo Installer Setup Wizard:   dist-installer\LAN-Saturn-Setup.exe
echo ========================================================
