#Requires AutoHotkey 2.0+

*CapsLock::supersub.change_mode()                                   ; Use CapsLock to toggle modes

class supersub {
    static notify_time := 1.5                                       ; How long to display tooltip (in sec)
    
    static mode := 0                                                ; Tracks none/super/sub mode
        , super_sub_map :=
            Map( '0' , ['⁰','₀']
                ,'1' , ['¹','₁']
                ,'2' , ['²','₂']
                ,'3' , ['³','₃']
                ,'4' , ['⁴','₄']
                ,'5' , ['⁵','₅']
                ,'6' , ['⁶','₆']
                ,'7' , ['⁷','₇']
                ,'8' , ['⁸','₈']
                ,'9' , ['⁹','₉']
                ,'++', ['⁺','₊']
                ,'-' , ['⁻','₋']
                ,'=' , ['⁼','₌']
                ,'+9', ['⁽','₍']
                ,'+0', ['⁾','₎'] )
    
    static __New() => this.make_hotkeys()                           ; Creates hotkeys at script launch
    
    static change_mode() {
        this.mode++                                                 ; Increment mode
        if this.mode > 2                                            ; If mode too high
            this.mode := 0                                          ;  reset to 0
        
        switch this.mode {                                          ; Notify user of current mode
            case 0: Tooltip('SuperSub Disabled')
            case 1: Tooltip('SuperSet On')
            case 2: Tooltip('SubSet On')
        }
        SetTimer((*) => ToolTip(), this.notify_time * -1000)        ; Clear tooltip
    }
    
    static make_hotkeys() {
        for key, sup_sub in this.super_sub_map {                    ; Loop through each key
            HotIf((*) => (this.mode = 1))                           ;  Hotkey only works if mode is 1 (superset)
            ,callback := ObjBindMethod(this, 'send', sup_sub[1])    ;  Create callback to run
            ,Hotkey('*' key, callback)                              ;  Assign hotkey to callback
            ,IsDigit(key) ? Hotkey('*Numpad' key, callback) : 0     ;  Also make numpad number keys
            ,HotIf((*) => (this.mode = 2))                          ;  Hotkey only works if mode is 2 (superset)
            ,callback := ObjBindMethod(this, 'send', sup_sub[2])    ;  Create callback to run
            ,Hotkey('*' key, callback)                              ;  Assign hotkey to callback
            ,IsDigit(key) ? Hotkey('*Numpad' key, callback) : 0     ;  Also make numpad number keys
        }
    }
    
    static send(key, *) => Send(key)                                ; Send whatever key is supplied
}