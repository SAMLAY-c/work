Set WshShell = CreateObject("WScript.Shell")
strDesktop = WshShell.SpecialFolders("Desktop")
set oShellLink = WshShell.CreateShortcut(strDesktop & "\Open Obsidian Daily Note.lnk")
oShellLink.TargetPath = "obsidian://advanced-uri?vault=work&daily=true"
oShellLink.WindowStyle = 1
oShellLink.IconLocation = "shell32.dll,13"
oShellLink.Description = "Quick access to Obsidian Daily Note"
oShellLink.Save

MsgBox "Desktop shortcut created successfully! You can find the 'Open Obsidian Daily Note' shortcut on your desktop now."