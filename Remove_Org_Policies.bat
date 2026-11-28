@echo off
title Windows & Browser Organization Policy Scanner & Remover
color 0B

:: Check for Administrator privileges
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [!] ERROR: Please right-click this file and select "Run as administrator".
    pause
    exit /b
)

cls
echo ============================================================================
echo   1. SCANNING FOR CONNECTED ORGANIZATIONS & ENROLLMENTS
echo ============================================================================
echo.
echo [Checking Windows Entra ID / Domain Join Status...]
dsregcmd /status | findstr /I "AzureAdJoined DomainJoined EnterpriseJoined TenantName"
echo.
echo [Checking MDM / Work or School Enrollment Keys...]
reg query "HKLM\SOFTWARE\Microsoft\Enrollments" /s /f "UPN" 2>nul | findstr /I "UPN"
echo.
echo ============================================================================
echo   2. SCANNING FOR LEFTOVER ORGANIZATION POLICIES (EDGE / CHROME / WINDOWS)
echo ============================================================================
echo.
set "FOUND=0"

for %%K in (
    "HKLM\SOFTWARE\Policies\Microsoft\Edge"
    "HKCU\SOFTWARE\Policies\Microsoft\Edge"
    "HKLM\SOFTWARE\Policies\Google\Chrome"
    "HKCU\SOFTWARE\Policies\Google\Chrome"
    "HKLM\SOFTWARE\Policies\Microsoft\Windows\System"
    "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection"
    "HKLM\SOFTWARE\Microsoft\PolicyManager\current\device"
) do (
    reg query %%K >nul 2>&1
    if not errorlevel 1 (
        echo [FOUND POLICY] %%~K
        set "FOUND=1"
    )
)

if "%FOUND%"=="0" (
    echo No leftover registry policy folders were found.
)

echo.
echo ============================================================================
echo   3. REMOVE POLICY RESTRICTIONS
echo ============================================================================
echo.
set /p "CHOICE=Do you want to delete all browser & Windows policy restrictions now? (Y/N): "
if /I not "%CHOICE%"=="Y" (
    echo.
    echo Operation cancelled. No changes were made.
    pause
    exit /b
)

echo.
echo [*] Closing Microsoft Edge and Google Chrome...
taskkill /F /IM msedge.exe >nul 2>&1
taskkill /F /IM chrome.exe >nul 2>&1

echo [*] Deleting Edge and Chrome organization policies...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Edge" /f >nul 2>&1
reg delete "HKCU\SOFTWARE\Policies\Microsoft\Edge" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Policies\Google\Chrome" /f >nul 2>&1
reg delete "HKCU\SOFTWARE\Policies\Google\Chrome" /f >nul 2>&1

echo [*] Deleting common Windows organization policy locks...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\Personalization" /f >nul 2>&1
reg delete "HKCU\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications" /f >nul 2>&1

echo [*] Refreshing Windows Group Policy...
gpupdate /force

echo.
echo ============================================================================
echo   DONE!
echo ============================================================================
echo 1. If Step 1 above still listed a "TenantName" or "UPN", you MUST also go to:
echo    Settings ^> Accounts ^> Access work or school ^> Select account ^> Disconnect
echo 2. Restart your PC for all Windows limits to fully clear.
echo.
pause