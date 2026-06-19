#Requires AutoHotkey v2.0
#SingleInstance Force
; =====================================================================
;  MacKeys.ahk  -  Win key behaves like the macOS Command (Cmd) key.
;     Win + key  = Cmd shortcuts.   Ctrl stays "real" Ctrl (terminal-safe).
;
;  MANUAL MODE SWITCH (no auto-detection):
;     This script RUNNING  = Mac mode.   NOT running = normal Windows.
;     Start Menu > "Keyboard Mode" > "Mac Mode (ON)" / "Normal Mode (OFF)"
;  Quick in-place toggle:  Ctrl+Win+Shift+M  (suspend / resume)
; =====================================================================

A_IconTip := "MacKeys  (Win = Cmd)"
_altHeld := false

; --- 1) Clipboard + universal app shortcuts  (Win+key -> Ctrl+key) ---
#c::Send("^c")           ; Cmd+C  copy
#v::Send("^v")           ; Cmd+V  paste
#x::Send("^x")           ; Cmd+X  cut
#z::Send("^z")           ; Cmd+Z  undo
#+z::Send("^y")          ; Cmd+Shift+Z  redo
#a::Send("^a")           ; Cmd+A  SELECT ALL
#s::Send("^s")           ; Cmd+S  save
#f::Send("^f")           ; Cmd+F  find
#p::Send("^p")           ; Cmd+P  print
#o::Send("^o")           ; Cmd+O  open
#n::Send("^n")           ; Cmd+N  new
#+n::Send("^+n")         ; Cmd+Shift+N
#t::Send("^t")           ; Cmd+T  new tab
#+t::Send("^+t")         ; Cmd+Shift+T  reopen tab
#w::Send("^w")           ; Cmd+W  close tab
#r::Send("^r")           ; Cmd+R  reload
#=::Send("^=")           ; Cmd+=  zoom in
#-::Send("^-")           ; Cmd+-  zoom out
#0::Send("^0")           ; Cmd+0  reset zoom

; --- 2) App / window management ---
#q::Send("!{F4}")        ; Cmd+Q  quit app
#m::WinMinimize("A")     ; Cmd+M  minimize
#h::WinMinimize("A")     ; Cmd+H  hide (minimize)
#Tab::AppSwitch(false)   ; Cmd+Tab  app switcher (hold Win, tap Tab)
#+Tab::AppSwitch(true)
AppSwitch(reverse) {
    global _altHeld
    if !_altHeld {
        Send("{Alt down}")
        _altHeld := true
        SetTimer(_ReleaseAlt, 30)
    }
    if reverse
        Send("{Shift down}{Tab}{Shift up}")
    else
        Send("{Tab}")
}
_ReleaseAlt() {
    global _altHeld
    if !GetKeyState("LWin", "P") && !GetKeyState("RWin", "P") {
        Send("{Alt up}")
        _altHeld := false
        SetTimer(_ReleaseAlt, 0)
    }
}
#SC029::CycleAppWindows()    ; Cmd+`  cycle windows of the same app
CycleAppWindows() {
    active := WinExist("A")
    if !active
        return
    exe := WinGetProcessName("A")
    list := WinGetList("ahk_exe " exe)
    if list.Length <= 1
        return
    idx := 0
    for i, h in list
        if (h = active) {
            idx := i
            break
        }
    nextIdx := (idx >= list.Length) ? 1 : idx + 1
    WinActivate("ahk_id " list[nextIdx])
}

; --- 3) macOS-style text navigation (Cmd+arrows / Option+arrows) ---
#Left::Send("{Home}")
#Right::Send("{End}")
#Up::Send("^{Home}")
#Down::Send("^{End}")
#+Left::Send("+{Home}")
#+Right::Send("+{End}")
#+Up::Send("^+{Home}")
#+Down::Send("^+{End}")
!Left::Send("^{Left}")
!Right::Send("^{Right}")
!+Left::Send("^+{Left}")
!+Right::Send("^+{Right}")
#Backspace::Send("+{Home}{Delete}")
!Backspace::Send("^+{Left}{Delete}")

; --- 3b) Emacs/readline line jumps.  #InputLevel 1 means these fire ONLY
;         on physical keys, so the Cmd->Ctrl sends above (e.g. Win+A -> ^a)
;         can never loop back into them. THIS is what fixes Cmd+A. ---
#InputLevel 1
^a::Send("{Home}")       ; Ctrl+A  line start   (select-all is Win+A / Cmd+A)
^b::Send("{End}")        ; Ctrl+B  line end
^e::Send("{End}")        ; Ctrl+E  line end (standard Emacs/macOS)
#InputLevel 0
#b::Send("^b")           ; Cmd+B  bold

; --- 4) Browser back / forward (Cmd+[ , Cmd+]) ---
#[::Send("!{Left}")
#]::Send("!{Right}")

; --- 4b) Input language switch (Ctrl+Space -> Win+Space, like macOS) ---
^Space::Send("#{Space}")

; --- 5) Quick in-place toggle (works even while suspended) ---
#SuspendExempt true
^#+m:: {
    Suspend(-1)
    ToolTip(A_IsSuspended ? "Mac mode: OFF (normal Windows)" : "Mac mode: ON (Win = Cmd)")
    SetTimer(() => ToolTip(), -1500)
}
#SuspendExempt false
