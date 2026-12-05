@echo off
REM ============================================================================
REM Tool Name   : HDMI_Display_Reset_v2.bat (Version 2.0)
REM Created On  : December 5, 2026
REM Author      : Suresh Jonnalagadda
REM Purpose     : Fixes HDMI "No Signal" / failure to mirror or extend to an
REM               external monitor when Windows disables or fails to load
REM               NVIDIA or AMD Radeon display drivers (Code 22 / Code 31).
REM How It Works:
REM   1. Requests Administrator privileges automatically (via UAC prompt).
REM   2. Checks both NVIDIA and AMD Radeon graphics cards first.
REM   3. If both cards are already OK, makes no changes (avoids screen flicker)
REM      and shows a pop-up with each card's full name and driver version.
REM   4. If either card has an error, enables and restarts both cards, then
REM      shows a pop-up confirming both cards are running fine.
REM ============================================================================

net session >nul 2>&1
if %errorlevel% neq 0 (
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$gpus = Get-PnpDevice -Class Display | Where-Object { $_.FriendlyName -match 'NVIDIA|AMD Radeon' }; " ^
  "$broken = $gpus | Where-Object { $_.Status -ne 'OK' }; " ^
  "if ($broken) { " ^
  "  foreach ($g in $gpus) { pnputil /enable-device $g.InstanceId | Out-Null }; " ^
  "  Start-Sleep -Seconds 2; " ^
  "  foreach ($g in ($gpus | Sort-Object { if ($_.FriendlyName -match 'AMD') { 0 } else { 1 } })) { " ^
  "    pnputil /restart-device $g.InstanceId | Out-Null " ^
  "  }; " ^
  "  Start-Sleep -Seconds 2; " ^
  "  $gpus = Get-PnpDevice -Class Display | Where-Object { $_.FriendlyName -match 'NVIDIA|AMD Radeon' }; " ^
  "  $stillBroken = $gpus | Where-Object { $_.Status -ne 'OK' }; " ^
  "  if ($stillBroken) { $header = 'Tried resetting display adapters, but an error remains:' ; $icon = 48 } " ^
  "  else { $header = 'Problem fixed! Both NVIDIA and AMD are running fine:' ; $icon = 64 } " ^
  "} else { " ^
  "  $header = 'Both graphics cards are already working fine (no changes made):' ; $icon = 64 " ^
  "}; " ^
  "$lines = foreach ($g in $gpus) { " ^
  "  $ver = (Get-PnpDeviceProperty -InstanceId $g.InstanceId -KeyName 'DEVPKEY_Device_DriverVersion' -ErrorAction SilentlyContinue).Data; " ^
  "  \"- $($g.FriendlyName) (Version: $ver) - Status: $($g.Status)\" " ^
  "}; " ^
  "$msg = $header + \"`r`n`r`n\" + ($lines -join \"`r`n\"); " ^
  "$ws = New-Object -ComObject WScript.Shell; " ^
  "$ws.Popup($msg, 15, 'HDMI Display Reset v2', $icon) | Out-Null"
