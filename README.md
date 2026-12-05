# HDMI Display Reset Tool (Windows 10/11 — NVIDIA & AMD Radeon)

**Use this tool when your secondary screen (external HDMI monitor) is not working or shows "No Signal" even though the HDMI cable is connected.**

- **Author:** Suresh Jonnalagadda
- **Platform:** Windows 10 / Windows 11 (64-bit)
- **Supported GPUs:** NVIDIA GeForce + AMD Radeon
- **License:** All Rights Reserved (Personal Use Only)

---

## Compatibility & Scope
- **Works on:** Windows 10 and Windows 11 laptops with **NVIDIA** and/or **AMD Radeon** display adapters.
- **Does NOT work on:**
  - **macOS or Linux** (uses Windows `pnputil`, PowerShell `Get-PnpDevice`, and VBScript).
  - **Intel-only graphics** (e.g., Intel UHD / Iris Xe) — `v3` checks specifically for `NVIDIA` and `AMD Radeon`.
  - **Physical hardware issues** (damaged HDMI cable/port, monitor powered off, or wrong HDMI input selected on the monitor).

---

## Background & What Problem This Tool Fixes
Imagine your external HDMI monitor was working normally, and then **all of a sudden** (most often right after a Windows restart), it stops displaying your laptop's screen. Even though the monitor, HDMI port, and cable are all working fine, the monitor shows **"No Signal / Entering Power Save Mode"** and Windows will not **mirror** or **extend** to it.

This tool was created after standard troubleshooting failed to restore the picture:
- `Win + P` (Project / Mirror / Extend) had no effect.
- `Win + Ctrl + Shift + B` (Windows graphics reset shortcut) did not bring the screen back.
- Full power cycling (laptop and monitor) and unplugging/replugging the HDMI cable did not fix it.

### Why It Happens
Under **Device Manager → Display adapters**, Windows can leave one or both graphics cards in an error state after a restart:
- **Code 22** (*This device is disabled*) on the NVIDIA or AMD Radeon display adapter.
- **Code 31** (*Windows cannot load the drivers required for this device*, status `0xC0000001`) on the AMD Radeon adapter.

Because HDMI output on hybrid-graphics laptops relies on both adapters working together, the monitor remains undetected until the affected display adapters are re-enabled and restarted cleanly.

---

## How It Works

```mermaid
flowchart TD
    A["Double-click HDMI_Display_Reset_v5.vbs"] --> B["Approve Administrator (UAC) Prompt"]
    B --> C{"NVIDIA or AMD GPU found?"}
    C -- "No (e.g. Intel-only)" --> G["Shows compatibility notice & exits"]
    C -- "Yes" --> D{"Are all GPUs Status = OK?"}
    D -- "Yes" --> E["No changes made (no screen flicker)"]
    D -- "No (Code 22 / Code 31)" --> F["Enable & restart display adapters via pnputil"]
    E --> H["Pop-up shows full GPU names, driver versions & OK status"]
    F --> H
```

---

## Versions Included

| Version | File(s) | Description |
| :--- | :--- | :--- |
| **v6.1** *(Recommended)* | `v6.1/HDMI_Display_Reset_v6.1.exe` | **Standalone `.exe` — no installation required, just double-click to run.** Highlights that it fixes secondary HDMI screens showing "No Signal" even when the HDMI cable is connected, and confirms when all NVIDIA/AMD drivers are working properly. |
| **v6.0** | `v6/HDMI_Display_Reset_v6.exe` | **Standalone `.exe`** — native Windows GUI window (no CMD window, no `.vbs` warning). |
| **v5.0** | `v5/HDMI_Display_Reset_v5.vbs` | **Single standalone `.vbs` file (no .ps1 needed, no CMD window).** |
| **v4.0** | `v4/HDMI_Display_Reset_v4.vbs` + `v4/HDMI_Display_Reset_v4.ps1` | **Silent GUI version with author signature in pop-up (no CMD window).** Same smart checks as v3, plus displays `Tool by Suresh Jonnalagadda` and the repo link inside the pop-up. |
| **v3.0** | `HDMI_Display_Reset_v4.vbs` + `HDMI_Display_Reset_v4.ps1` | **Silent GUI version (no Command Prompt window).** Checks for NVIDIA/AMD GPUs, skips changes if both are already `OK`, fixes disabled/error adapters, and shows a pop-up with full GPU names, driver versions, and status (auto-closes after 15 seconds). |
| **v2.0** | `v2/HDMI_Display_Reset_v2.bat` | Smart Command Prompt version with pre-check and pop-up window. |
| **v1.0** | `v1/HDMI_Display_Reset_v1.bat` | Original Command Prompt script that always enables and restarts both display adapters (`pnputil`). |

---

## How to Use
**No installation required** — it is a standalone `.exe` file.
1. Download **`HDMI_Display_Reset_v6.1.zip`** from the **[Releases](https://github.com/SureshJonna/HDMI-Display-Reset-Tool/releases)** page and extract **`HDMI_Display_Reset_v6.1.exe`**.
2. Double-click **`HDMI_Display_Reset_v6.1.exe`**.
3. Click **Yes** on the Windows **User Account Control (UAC)** Administrator prompt.
4. A clean status window will appear confirming the status and driver versions of your NVIDIA and AMD Radeon graphics cards.

---

## Edge Cases & Limitations
- **Already working screen:** In `v2.0` and `v3.0`, if both graphics cards are already `OK`, the tool makes **no changes** so your screen will not flicker or rearrange open windows.
- **Brief screen flicker during a fix:** When a GPU actually has an error and is restarted, your laptop screen may flicker black for 2–3 seconds while Windows reloads the driver.
- **Intel-only or unsupported GPUs:** `v3.0` detects if no NVIDIA/AMD Radeon GPU is present and exits cleanly with a notice.
- **Virtual display adapters ignored:** Virtual drivers (such as `MS Idd Device`) are intentionally ignored.
- **Driver locked / reboot required:** If Windows cannot unload a locked driver file, `v3.0` will warn that an error remains and a Windows restart may be needed.
- **Hardware / cable / input:** If both GPUs report `OK` and there is still no signal, verify the HDMI cable is seated firmly and the monitor is set to the correct HDMI input (e.g., `HDMI 1` vs `HDMI 2`).
