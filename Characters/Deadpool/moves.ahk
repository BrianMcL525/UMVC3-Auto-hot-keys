#Include "../../Helper_Functions/motions.ahk"
#Include "../../Helper_Functions/core.ahk"

QuickWork(side, btn) {
    if (side = "p1") {
        QCB()
    } else {
        QCF()
    }
    Press(btn)
}

Bolo(side, time := 4) {
    if (side = "p1") {
        QCF()
    } else {
        QCB()
    }
    Press("l")
    Sleep Frames(time)
    Press("h")
}

Katanarama(side, btn, btn2, waitFrames := 16) {
    if (side = "p1") {
        DP()
    } else {
        RDP()
    }
    Press(btn)
    Sleep Frames(waitFrames)
    if (btn2) {
        Press(btn2)
    }
}

Teleport(side, btn) {
    if (side = "p1") {
        DP()
    } else {
        RDP()
    }
    Press(btn)
}

Nade(side, time := 4) {
    if (side = "p1") {
        QCF()
    } else {
        QCB()
    }
    Press("l")
    Sleep Frames(time)
    Press("m")
}

HHT(side, time := 4) {
    if (side = "p1") {
        QCF()
    } else {
        QCB()
    }
    Press2("1", "d")
}