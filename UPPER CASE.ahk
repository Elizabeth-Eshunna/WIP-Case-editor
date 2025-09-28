F20::
  Clipboard:=""
  Send ^c
  ClipWait
  Clipboard:=% Format("{:U}",Clipboard)
  Send ^v
Return