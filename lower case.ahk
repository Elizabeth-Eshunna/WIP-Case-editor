F20::
  Clipboard:=""
  Send ^c
  ClipWait
  Clipboard:=% Format("{:L}",Clipboard)
  Send ^v
Return