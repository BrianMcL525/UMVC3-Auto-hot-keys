#Include "core.ahk"

DP() {
    Press("right")
    Press("down")
    Press2("down", "right")
}

RDP() {
    Press("left")
    Press("down")
    Press2("down", "left")
}
; QCB
QCB() {
    ; Down
    Press("down")

    ; Down-back
    Press2("down", "left")

    ; Back
    Press("left")
}

QCF() {
    ; Down
    Press("down")

    ; Down-back
    Press2("down", "right")

    ; Back
    Press("right")
}