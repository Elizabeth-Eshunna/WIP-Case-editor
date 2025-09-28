F1:: 
  Clipboard:=""
  Send ^c
  ClipWait
  Clipboard:=RegExReplace(Clipboard, "([a-z]+)|([A-Z]+)", "$U1$L2")
  Send ^v
Return 
