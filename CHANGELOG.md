# Changelog

## v6.1 (2026-12-06)
- Highlighted the core purpose in both the tool window and `README.md`: **fixes secondary HDMI screens showing "No Signal" even when the HDMI cable is connected**.
- Updated the status window to confirm when all NVIDIA & AMD graphics drivers are working and the secondary screen is ready.

## v6.0 (2026-12-06)
- Compiled a standalone native Windows executable (`v6/HDMI_Display_Reset_v6.exe`) — **no installation required**, just double-click to run.
- Renamed repository to `HDMI-Display-Reset-Tool`.

## v5.0 (2026-12-06)
- Combined .vbs and .ps1 into a **single standalone file** (5/HDMI_Display_Reset_v5.vbs) using embedded PowerShell (-EncodedCommand).
- Organized all versions into separate folders (1/, 2/, 3/, 4/, 5/).
## v4.0 (2026-12-06)
- Added author signature (Tool by Suresh Jonnalagadda and repository URL) directly inside the pop-up status window (HDMI_Display_Reset_v4.vbs + HDMI_Display_Reset_v4.ps1).
## v3.0 (2026-12-05)
- Added silent VBScript launcher (`HDMI_Display_Reset_v3.vbs`) + PowerShell worker (`HDMI_Display_Reset_v3.ps1`) with **no Command Prompt window**.
- Dynamically detects NVIDIA and AMD Radeon adapters across Windows 10/11 laptops.
- Displays a Windows pop-up confirming both GPUs' full names, driver versions, and status (auto-closes after 15 seconds).

## v2.0 (2026-12-05)
- Added smart pre-check: if both GPUs are already `OK`, makes no changes (avoids unnecessary screen flicker).
- Added Windows pop-up confirmation dialog with full card names and driver versions.

## v1.0 (2026-12-05)
- Initial release (`HDMI_Display_Reset_v1.bat`): automatically elevates to Administrator, enables and restarts both display adapters via `pnputil`.
