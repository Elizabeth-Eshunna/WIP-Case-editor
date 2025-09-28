F1:: 
  len     := StrLen(Clipboard)
  start   := A_TickCount


;insert code here
 
 
  elapsed := A_TickCount - start
  MsgBox, 64, Result, Length: %len%`n`nElapsed: %elapsed% ms

Return 
