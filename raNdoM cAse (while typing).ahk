;capslock on to randomize

RandomCase(c) {
  Random, rand, 0, 1
  if rand {
    StringUpper, output, c
  } else {
    StringLower, output, c  
  }
  return output
}

Studly() {
  c := A_ThisHotKey
  c := RandomCase(c)
  SendInput %c%
}

; Make hotkeys for all ASCII letters.
alpha := "abcdefghijklmnopqrstuvwxyz"
Loop % StrLen(alpha) {
  c := SubStr(alpha, A_Index, 1)
  #UseHook on
  Hotkey % c, Studly
}

return