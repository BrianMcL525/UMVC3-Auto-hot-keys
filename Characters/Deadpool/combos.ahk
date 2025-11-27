#Include "../../Helper_Functions/core.ahk"
#Include "moves.ahk"

BoloBnB(noL, side1, side2, dash1, dash2, djEnder) {
    if (!noL) {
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
    if (!djEnder) {
        Press("h")
        Sleep Frames(10)
        Press("s")
    } else {
        Sleep Frames(3)
        DoubleJumpS(dash2)
    }
}

DoomUnscale() {
    BoloBnB(false, "p1", "p2", "left", "right", false)

    Sleep Frames(67) ; 62 lowest , 77 highetst for bhb 67 works

    Katanarama("p1", "h", "h")

    Sleep Frames(58) ;58 and 1 or 57 and 2 works 57 more consistent  59 and 2 for hulk
    Press2("0", "2")
    ; Sleep Frames(5)
    Bolo("p2", 3) ; and 1
    Sleep Frames(51) ; 51 works with 57 and 2
    Press2("l", "h")
    BoloBnB(true, "p2", "p1", "right", "left", true)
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