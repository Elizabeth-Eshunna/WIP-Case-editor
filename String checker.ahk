F20::
  Clipboard:=""
  Send ^c
  ClipWait
  MsgBox % "The length of the string is " StrLen(Clipboard)
  msgbox, % A.size(A.words(Clipboard))
  msgbox, % strLen(strReplace(Clipboard, " "))
  Send ^v
Return


;;ADD WORD COUNTER
;
;vText := "This isn't a test. This is just an exercise. Promise."
;; number of words
;msgbox, % A.size(A.words(vText))
;; => 10
;
;; number of characters (including spaces)
;msgbox, % strLen(vText)
;; => 53
;
;; number of characters (not counting spaces)
;msgbox, % strLen(strReplace(vText, " "))
;; => 44