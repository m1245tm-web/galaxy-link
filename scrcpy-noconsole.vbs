Dim fso, shell, basePath
Set fso = CreateObject("Scripting.FileSystemObject")
Set shell = CreateObject("WScript.Shell")
basePath = fso.GetParentFolderName(WScript.ScriptFullName)

' Use the companion launcher so paths work even when started from a shortcut.
strCommand = "cmd /c """ & basePath & "\scrcpy-console.bat"""

For Each Arg In WScript.Arguments
    strCommand = strCommand & " """ & replace(Arg, """", """""""""") & """"
Next

shell.Run strCommand, 0, false
