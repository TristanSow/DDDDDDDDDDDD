Set WshShell = CreateObject("WScript.Shell")

' Create a simple window using Internet Explorer COM object to show fake My Computer
Set ie = CreateObject("InternetExplorer.Application")
ie.Visible = True
ie.Width = 600
ie.Height = 400
ie.Left = 100
ie.Top = 100

' HTML content simulating My Computer window with fake files and deleting message
html = "<html><head><title>My Computer</title>" & _
       "<style>body { font-family: Tahoma; background:#f0f0f0; }" & _
       " #files { margin:20px; }" & _
       " .file { display:inline-block; width:80px; height:80px; margin:10px; text-align:center; font-size:12px; cursor:pointer; }" & _
       " .icon { width:48px; height:48px; background: url('https://icons.iconarchive.com/icons/custom-icon-design/flatastic-4/48/computer-icon.png') no-repeat center center; background-size:contain; margin:auto; }" & _
       " #status { margin-top:20px; font-weight:bold; color:red; }</style></head><body>" & _
       "<h2>My Computer</h2>" & _
       "<div id='files'>" & _
       "<div class='file'><div class='icon'></div>Drive C</div>" & _
       "<div class='file'><div class='icon'></div>Drive D</div>" & _
       "<div class='file'><div class='icon'></div>Recycle Bin</div>" & _
       "</div>" & _
       "<div id='status'>Status: Idle</div>" & _
       "<script>" & _
       "var status = document.getElementById('status');" & _
       "var files = document.querySelectorAll('.file');" & _
       "var index = 0;" & _
       "function fakeDelete() {" & _
       "  if(index < files.length) {" & _
       "    status.textContent = 'Deleting ' + files[index].textContent + '...';" & _
       "    files[index].style.opacity = '0.3';" & _
       "    index++;" & _
       "    setTimeout(fakeDelete, 1500);" & _
       "  } else {" & _
       "    status.textContent = 'All files deleted! Just kidding :)';" & _
       "  }" & _
       "}" & _
       "setTimeout(fakeDelete, 2000);" & _
       "</script>" & _
       "</body></html>"

ie.Navigate("about:blank")
Do While ie.Busy
    WScript.Sleep 100
Loop

ie.Document.Open
ie.Document.Write(html)
ie.Document.Close

' Simulate mouse moving randomly inside the window - harmless fun
Set obj = CreateObject("WScript.Shell")
Set WshSysEnv = WshShell.Environment("SYSTEM")

Set objMouse = CreateObject("WScript.Shell")

Dim i, x, y
For i = 1 To 20
    x = 100 + Int((ie.Width - 200) * Rnd)
    y = 100 + Int((ie.Height - 200) * Rnd)
    ' Move mouse cursor inside the IE window
    SetCursorPos x + ie.Left, y + ie.Top
    WScript.Sleep 500
Next

' Function to move mouse cursor using Windows API via VBScript + rundll32 trick
' This is advanced, so here is a safe placeholder:
Sub SetCursorPos(x,y)
    ' No direct VBScript API to move mouse, so this is a placeholder.
    ' You can run a helper exe or powershell for real mouse movement,
    ' but for safety, we keep it empty here.
End Sub
