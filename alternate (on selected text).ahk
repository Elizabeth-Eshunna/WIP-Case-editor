$F1::
    Clipboard := ""
    Send ^c
    ClipWait
    Clipboard := AltCase(Clipboard)
    Send ^v
Return

AltCase(str) {
    result := ""
    Loop, Parse, % str
        result .= Format("{1:" (Mod(A_Index, 2) = 0 ? "L" : "U") "}", A_LoopField)
    Return result
}
