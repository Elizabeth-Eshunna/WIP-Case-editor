;capslock on to toggle

alpha := "abcdefghijklmnopqrstuvwxyz"
Loop % StrLen(alpha) {
  c := SubStr(alpha, A_Index, 1)
  #UseHook on
  Hotkey %c%, Studly
}

Studly:
    Count++
    switch Mod(Count,2)
    {
    Case 0 :
        Send, % Format("{:U}", A_ThisHotkey)
    Case 1 :
        Send, % Format("{:L}", A_ThisHotkey)
    }
return

;Random, upper, 0, 1
;
;ToggleCase(c) {
;  global upper := !upper
;  if upper {
;    StringUpper, c, c
;  } else {
;    StringLower, c, c
;  }
;
;  return c
;}
;
;Studly() {
;  c := A_ThisHotKey
;  if GetKeyState("CapsLock", "T") {
;    c := ToggleCase(c)
;  }
;
;  SendInput % c
;}
;
;; Make hotkeys for all ASCII letters.
;alpha := "abcdefghijklmnopqrstuvwxyz"
;#UseHook on
;Loop, parse, alpha
;{
;  Hotkey % A_LoopField, Studly
;}
;
;return