@echo off
REM ============================================================================
REM Tool Name   : HDMI_Display_Reset_v1.bat (Version 1.0)
REM Created On  : December 5, 2026
REM Author      : Suresh Jonnalagadda
REM Purpose     : Fixes HDMI "No Signal" on an external monitor when Windows
REM               disables or fails to load the NVIDIA or AMD Radeon display
REM               drivers after a restart (Error Code 22 or Error Code 31).
REM How It Works:
REM   1. Requests Administrator privileges automatically (via UAC prompt).
REM   2. Enables both NVIDIA and AMD Radeon display adapters.
REM   3. Restarts both display adapters (AMD first, then NVIDIA).
REM   4. Waits 5 seconds and closes automatically.
REM ============================================================================

net session >nul 2>&1
if %errorlevel% neq 0 (
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

echo Resetting display adapters for HDMI output...
pnputil /enable-device "PCI\VEN_10DE&DEV_1F9D&SUBSYS_3A5D17AA&REV_A1\4&C337064&0&0009"
pnputil /enable-device "PCI\VEN_1002&DEV_1638&SUBSYS_3A5D17AA&REV_C5\4&20C24D55&0&0041"

powershell -NoProfile -Command "Start-Sleep -Seconds 2"

pnputil /restart-device "PCI\VEN_1002&DEV_1638&SUBSYS_3A5D17AA&REV_C5\4&20C24D55&0&0041"
pnputil /restart-device "PCI\VEN_10DE&DEV_1F9D&SUBSYS_3A5D17AA&REV_A1\4&C337064&0&0009"

echo.
echo Done! Your HDMI monitor should turn back on in a few seconds.
powershell -NoProfile -Command "Start-Sleep -Seconds 5"
