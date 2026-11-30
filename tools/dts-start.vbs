' Drawing to STEP: what the desktop icon runs (copy at Documents\Drawing to STEP\start.vbs).
' Nothing runs until Roo double-clicks the icon. Then:
'   - if the desk is already running: just open the dashboard;
'   - otherwise: start the desk hidden (run-desk.cmd), which also opens Fusion, and open the
'     dashboard as soon as the desk answers.
' Stop it with "Stop service" on the dashboard.
Option Explicit
Dim sh, base, url, i
Set sh = CreateObject("WScript.Shell")
base = sh.ExpandEnvironmentStrings("%USERPROFILE%") & "\Documents\Drawing to STEP\"
url = "http://localhost:7781/"

Function DeskUp()
  Dim http
  DeskUp = False
  On Error Resume Next
  Set http = CreateObject("MSXML2.ServerXMLHTTP.6.0")
  http.setTimeouts 1000, 1000, 2000, 2000
  http.Open "GET", url, False
  http.Send
  If Err.Number = 0 Then If http.Status = 200 Then DeskUp = True
  On Error GoTo 0
End Function

If Not DeskUp() Then
  sh.Run """" & base & "run-desk.cmd""", 0, False
  ' The first start refreshes the code from GitHub, so allow up to two minutes.
  For i = 1 To 120
    WScript.Sleep 1000
    If DeskUp() Then Exit For
  Next
  If Not DeskUp() Then
    MsgBox "Drawing to STEP did not start within two minutes." & vbCrLf & _
      "See Documents\Drawing to STEP\desk-autostart.log", vbExclamation, "Drawing to STEP"
    WScript.Quit 1
  End If
End If
sh.Run url
