#Requires AutoHotkey v2.0
; Toggle the keyboard mode:
;   MacKeys running      -> close it   -> Normal Windows keys
;   MacKeys not running  -> start it   -> Mac mode (Win = Cmd)
DetectHiddenWindows(true)
SetTitleMatchMode(2)
mac := A_ScriptDir . "\MacKeys.ahk"
if WinExist("MacKeys.ahk ahk_class AutoHotkey") {
    WinClose()
    Flash("Normal Windows mode")
} else {
    Run('"' . A_AhkPath . '" "' . mac . '"')
    Flash("Mac mode   (Win = Cmd)")
}
ExitApp

Flash(msg) {
    ToolTip("  " . msg . "  ")
    Sleep(1100)
    ToolTip()
}
