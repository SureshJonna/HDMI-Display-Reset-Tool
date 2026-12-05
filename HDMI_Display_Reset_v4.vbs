' ============================================================================
' Tool Name   : HDMI_Display_Reset_v4.vbs (Version 4.0)
' Created On  : December 6, 2026
' Author      : Suresh Jonnalagadda
' Purpose     : Silent launcher for HDMI_Display_Reset_v4.ps1.
'               Runs with zero Command Prompt (CMD) window and shows only
'               the Windows pop-up status window.
' ============================================================================

Set shell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")

isAdmin = False
On Error Resume Next
shell.RegRead "HKEY_USERS\S-1-5-19\Environment\TEMP"
If Err.Number = 0 Then isAdmin = True
On Error GoTo 0

If Not isAdmin Then
    Set app = CreateObject("Shell.Application")
    app.ShellExecute "wscript.exe", """" & WScript.ScriptFullName & """", "", "runas", 0
    WScript.Quit
End If

scriptDir = fso.GetParentFolderName(WScript.ScriptFullName)
ps1Path = fso.BuildPath(scriptDir, "HDMI_Display_Reset_v4.ps1")

cmd = "powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File """ & ps1Path & """"
shell.Run cmd, 0, True
