;--------------------------------------------------
; Space and Shift
;-----
;
;--------------------------------------------------
#Requires AutoHotkey v2.0

;--------------------------------
; global variables.
;--------------------------------
global gIsSpaceDown      := false
global gBeginTickOfSandS := 0

;--------------------------------
*Space:: {
    if (!isSandSMode()) {
        beginSandS()
    }
}

;--------------------------------
*Space Up:: {
    if (isSandSMode()) {
        endSandS()
    }
}

;--------------------------------
isSandSMode() {
    global gIsSpaceDown
    return gIsSpaceDown
}

;--------------------------------
beginSandS() {
    global gIsSpaceDown, gBeginTickOfSandS

    gIsSpaceDown      := true
    gBeginTickOfSandS := A_TickCount
    Send("{RShift Down}")
}

;--------------------------------
endSandS() {
    global gIsSpaceDown, gBeginTickOfSandS

    gIsSpaceDown := false
    Send("{RShift Up}")

    if ((A_TickCount - gBeginTickOfSandS) < 200) {
        Send("{Space}")
    }
}
