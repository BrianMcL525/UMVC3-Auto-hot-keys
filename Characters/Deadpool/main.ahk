#Requires AutoHotkey v2.0
#SingleInstance Force

; ================================
;  WORKS ONLY WHEN UMVC3 IS ACTIVE
; ================================
#HotIf WinActive("ULTIMATE MARVEL VS. CAPCOM 3")

; Improve reliability for games
SetKeyDelay 20, 20

; =========
; INCLUDES
; =========
#Include "../../Helper_Functions/core.ahk"
#Include combos.ahk


; F1 = BNB
F1:: {
    Restart()
    Sleep Frames(60)    ; wait for you to prepare

    Press2("l", "m")
    Sleep Frames(20)

    BnB()
}
F2:: {
    Restart()
    Sleep Frames(60)    ; wait for you to prepare

    Press2("l", "m")
    Sleep Frames(20)

    DoomUnscale()
}

F3:: {
    Restart()
    Sleep Frames(60)    ; wait for you to prepare

    Press2("l", "m")
    Sleep Frames(20)

    DanteUnscale()
}

F4:: {
    Restart()
    Sleep Frames(60)    ; wait for you to prepare

    Press2("l", "m")
    Sleep Frames(20)

    VergilUnscale()
}
;restart
`:: {
    ToolTip("Restarting script...")
    Sleep 500
    Reload
}

#HotIf