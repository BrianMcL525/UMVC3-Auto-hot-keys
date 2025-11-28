#Include "../../Helper_Functions/core.ahk"
#Include "moves.ahk"

QuickWorkBolo(lightStarter, side1, side2, dash1, dash2, doubleJump) {
    if (lightStarter) {
        Press("l")          ; L
        Sleep Frames(5)
    }

    Press2("down", "m")    ; Down + M (c.M)
    Sleep Frames(10)

    Press("h")          ; H
    Sleep Frames(3)

    QuickWork(side1, "h")
    Sleep Frames(65)

    DashS(dash1)

    Press("h")
    Sleep Frames(3)
    Bolo(side2)

    Sleep Frames(55)
    QuickWork(side2, "h")

    Sleep Frames(60)

    DashS(dash2)
    if (!doubleJump) {
        Press("h")
        Sleep Frames(10)
        Press("s")
    } else {
        Sleep Frames(3)
        DoubleJumpS(dash2)
    }
}

DoomUnscale() {
    QuickWorkBolo(true, "p1", "p2", "left", "right", false)

    Sleep Frames(67) ; 62 lowest , 77 highetst for bhb 67 works
    Katanarama("p1", "h", "h")

    ; taunt + assist then bolo
    Sleep Frames(57) ;58 and 1 or 57 and 2 works 57 more consistent  59 and 2 for hulk
    Press2("0", "2")
    Bolo("p2", 2) ; and 1

    ; unscale follow up combo
    Sleep Frames(51) ; 51 works with 57 and 2
    Press2("l", "h")
    QuickWorkBolo(false, "p2", "p1", "right", "left", true)
    Sleep Frames(50)
    Press2("d", "1")
    Sleep Frames(13)
    Katanarama("p2", "h", "h", 20)
    Sleep Frames(17)
    HHT("p2")
    MashAttacks(3.5)
    HHT("p2")
    MashAttacks(5)
}

BnB() {
    QuickWorkBolo(true, "p1", "p2", "left", "right", false)
    Sleep Frames(67) ; 62 lowest , 77 highetst for bhb 67 works
    Katanarama("p1", "h", "h")
    Sleep Frames(50)
    Katanarama("p2", "m", "h")
    Sleep Frames(20)
    HHT("p2")
    MashAttacks(3.5)
}

DanteUnscale() {
    QuickWorkBolo(true, "p1", "p2", "left", "right", false)

    Sleep Frames(67) ; 62 lowest , 77 highetst for bhb 67 works
    Katanarama("p1", "h", "h")

    ; teleport taunt + assist, bolo
    Sleep Frames(15) ; 15 30 and 4 works on nova
    Teleport("p2", "m")
    Sleep Frames(30) ;58 and 1 or 57 and 2 works 57 more consistent  59 and 2 for hulk
    Press2("0", "1")
    Bolo("p1", 4) ; and 1

    ; unscale follow up combo
    Sleep Frames(51) ; 51 works with 57 and 2
    Dash()
    Sleep Frames(6)
    Press("h")
    QuickWork("p1", "h")
}

VergilUnscale() {
    QuickWorkBolo(true, "p1", "p2", "left", "right", false)

    Sleep Frames(70) ; 62 lowest , 77 highetst for bhb 67 works
    Katanarama("p1", "h", "h")

    ; teleport taunt + assist, bolo
    Sleep Frames(17)
    Teleport("p2", "m")
    Sleep Frames(30)
    Press2("0", "2")
    Sleep Frames(5)
    Bolo("p1", 4)

    ; unscale follow up combo
    Sleep Frames(51) ; 51 works with 57 and 2
    QuickWork("p1", "h")
}