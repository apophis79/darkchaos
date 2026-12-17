' Configure table-owned media settings before Glf_Init.
' Set bcpDebug True to attach to an already running development project.
Sub ConfigureDarkChaosBcp()
    Dim mediaFiles : Set mediaFiles = CreateObject("Scripting.FileSystemObject")
    Set glf_bcpTransportFactory = GetRef("CreateDarkChaosBcpTransport")
    bcpDebug = False
    bcpPort = 5050
    ' Development uses the same project-root working directory as the table loader.
    bcpLocalPathToGodot = mediaFiles.GetAbsolutePathName("build\godot-editor\Godot_v4.8-stable_win64.exe")
    bcpLocalPathToProject = mediaFiles.GetAbsolutePathName("godot\DarkChaos-Dev-gmcdisplay")
    bcpDisplaySettings.RemoveAll
    bcpDisplaySettings.Add "name", "DefaultDisplay"
    bcpDisplaySettings.Add "width", 1280
    bcpDisplaySettings.Add "height", 720
    bcpDisplaySettings.Add "id", 0
    bcpDisplaySettings.Add "dmdstyle", False
End Sub

Function CreateDarkChaosBcpTransport()
    If glf_production_mode Then
        Set CreateDarkChaosBcpTransport = CreatePluginObject("GMC.Controller")
    Else
        Set CreateDarkChaosBcpTransport = CreatePluginObject("BCP.Controller")
    End If
End Function
