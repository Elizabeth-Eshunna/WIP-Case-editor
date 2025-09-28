F20::
  Clipboard:=""
  Send ^c
  ClipWait
  Clipboard:=% Format("{:T}",Clipboard)
  Send ^v
Return