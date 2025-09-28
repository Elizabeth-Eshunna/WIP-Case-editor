F20::
	Clipboard:=""
  Send ^c
  ClipWait
	SendInput, % CaseRandomizer(Clipboard)
return

; Randomizer function
CaseRandomizer(textInput){
	; Blank result var
	result	:= ""
	
	; Loop through text
	Loop, Parse, textInput
	{
		; Randomize between 0 and 1
		Random, rand, 0, 1
		
		; If random number is 1
		if (rand = 1)
			; make this character lowercase
			StringLower, thisChr, A_LoopField
		; If random number is not 1
		else
			; make this character uppercase
			StringUpper, thisChr, A_LoopField
		
		; Append to result
		result	.= thisChr
	}
	
	; Return end result
	return result
}