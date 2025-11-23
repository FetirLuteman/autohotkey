#Requires AutoHotkey v2.0+

SetTitleMatchMode("3") ; Match partial window titles

; How many steps?
rounds := 2 * 4 ; 2 lines 4 times 
pumpkinSteps := 8

; Get the Roblox window
robloxWin := WinExist("Roblox")

if !robloxWin {
    MsgBox("Roblox window not found. Make sure Roblox is running!")
    ExitApp
}

; Get window title for confirmation
;title := WinGetTitle("ahk_id " . robloxWin)
;MsgBox("Found window:`nID: " . robloxWin . "`nTitle: " . title)


WinActivate("ahk_id " . robloxWin)

Sleep 500 ; wait for window to activate

;MsgBox("Sending 'w' key " steps " times to Roblox window...")

Loop rounds  {
    Loop pumpkinSteps {
        ; use SendInput and explicit down/up for better reliability with games
        SendInput "{e down}" ; tap 'e' key
        Sleep 650
        SendInput "{e up}"
        SendInput "{w down}" ; tap 'w' key
        Sleep 215
        SendInput "{w up}"
    }
    ; final pumpkin step
    SendInput "{e down}" ; tap 'e' key
    Sleep 650
    SendInput "{e up}"

    Sleep 1000 ; pause between cycles

    ;turn left
    SendInput "{Left down}"
    sleep 755
    SendInput "{Left up}"

    ; walk to next lane
    SendInput "{w down}" ; tap 'w' key
    Sleep 320
    SendInput "{w up}"

    ; turn left again
    SendInput "{Left down}"
    sleep 755
    SendInput "{Left up}"

}

ExitApp

