' One-time setup: puts the "Drawing to STEP" icon on the desktop (run: cscript tools\dts-make-shortcut.vbs).
' The icon runs Documents\Drawing to STEP\start.vbs, which starts the desk, Fusion and Claude on demand.
Option Explicit
Dim sh, base, desk, lnk
Set sh = CreateObject("WScript.Shell")
base = sh.ExpandEnvironmentStrings("%USERPROFILE%") & "\Documents\Drawing to STEP\"
desk = sh.SpecialFolders("Desktop")
Set lnk = sh.CreateShortcut(desk & "\Drawing to STEP.lnk")
lnk.TargetPath = sh.ExpandEnvironmentStrings("%WINDIR%") & "\System32\wscript.exe"
lnk.Arguments = """" & base & "start.vbs"""
lnk.WorkingDirectory = base
lnk.IconLocation = base & "dts-icon.ico,0"
lnk.Description = "Start Drawing to STEP (desk, Fusion and Claude)"
lnk.Save
WScript.Echo "Shortcut: " & desk & "\Drawing to STEP.lnk"
