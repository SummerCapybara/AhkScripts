trans := false

!o:: {
    global trans
    trans := !trans

    if (trans) {
        SetTimer(TransparentLoop, 100)
    } else {
        SetTimer(TransparentLoop, 0)
        WinSetTransparent(255, "A")
    }
}

TransparentLoop() {
    OutputDebug("transparent")
    WinSetTransparent(225, "A")
}