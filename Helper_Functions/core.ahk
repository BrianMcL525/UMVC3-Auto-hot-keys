; Convert frames to milliseconds (60 fps)
Frames(f) {
    return Round(f * (1000.0 / 60.0))
}

; Tap a single key
Press(key, holdMs := 40) {
    Send("{" key " down}")
    Sleep holdMs
    Send("{" key " up}")
}

; Hold two keys together (ex: Down+M, Forward+H, etc.)
Press2(key1, key2, holdMs := 40) {
    Send("{" key1 " down}")
    Send("{" key2 " down}")
    Sleep holdMs
    Send("{" key2 " up}")
    Send("{" key1 " up}")
}

DashS(btn, time := 5) {
    Dash()       ; dash (your dash key)
    Sleep Frames(time)     ; delay after dash
    Press("s")          ; S (your Special / Launcher)
    Sleep Frames(5)     ;
    Press2("up", btn, 300)     ; up left
}

Restart() {
    Press("Esc")
    Sleep Frames(10)
    Press("Enter")
}

Dash() {
    Press2("l", "m")
}

DoubleJumpS(side) {
    Press2("up", side)
    Press("s")
}

MashAttacks(seconds) {
    endTime := A_TickCount + (seconds * 1000)

    while (A_TickCount < endTime) {
        Press("l")
        Press("m")
        Press("h")
    }
}