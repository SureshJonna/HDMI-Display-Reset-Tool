<#
Tool Name   : HDMI_Display_Reset_v4.ps1 (Version 4.0)
Created On  : December 6, 2026
Author      : Suresh Jonnalagadda
Purpose     : Fixes HDMI "No Signal" / failure to mirror or extend to an external
              monitor on Windows 10/11 hybrid-graphics laptops (NVIDIA + AMD Radeon)
              without showing any Command Prompt window, and includes author credit
              in the pop-up window.
#>

$ws = New-Object -ComObject WScript.Shell
$credit = "Tool by Suresh Jonnalagadda`r`ngithub.com/SureshJonna/HDMI-Display-Reset"
$gpus = Get-PnpDevice -Class Display | Where-Object { $_.FriendlyName -match 'NVIDIA|AMD Radeon' }

if (-not $gpus) {
    $ws.Popup("No NVIDIA or AMD Radeon graphics card was found.`r`n`r`nThis tool only supports Windows 10/11 laptops with NVIDIA and/or AMD Radeon graphics.`r`n`r`n$credit", 15, 'HDMI Display Reset v4', 48) | Out-Null
    exit 0
}

$broken = $gpus | Where-Object { $_.Status -ne 'OK' }

if ($broken) {
    foreach ($g in $gpus) { pnputil /enable-device $g.InstanceId | Out-Null }
    Start-Sleep -Seconds 2
    foreach ($g in ($gpus | Sort-Object { if ($_.FriendlyName -match 'AMD') { 0 } else { 1 } })) {
        pnputil /restart-device $g.InstanceId | Out-Null
    }
    Start-Sleep -Seconds 2
    $gpus = Get-PnpDevice -Class Display | Where-Object { $_.FriendlyName -match 'NVIDIA|AMD Radeon' }
    $stillBroken = $gpus | Where-Object { $_.Status -ne 'OK' }
    if ($stillBroken) {
        $header = 'Tried resetting display adapters, but an error remains (a Windows restart may be needed):'
        $icon = 48
    } else {
        $header = 'Problem fixed! Both NVIDIA and AMD are running fine:'
        $icon = 64
    }
} else {
    $header = 'Both graphics cards are already working fine (no changes made):'
    $icon = 64
}

$lines = foreach ($g in $gpus) {
    $ver = (Get-PnpDeviceProperty -InstanceId $g.InstanceId -KeyName 'DEVPKEY_Device_DriverVersion' -ErrorAction SilentlyContinue).Data
    "- $($g.FriendlyName) (Version: $ver) - Status: $($g.Status)"
}

$msg = $header + "`r`n`r`n" + ($lines -join "`r`n") + "`r`n`r`n" + $credit
$ws.Popup($msg, 15, 'HDMI Display Reset v4', $icon) | Out-Null
