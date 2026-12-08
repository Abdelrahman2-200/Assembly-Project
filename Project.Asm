; ===== Elevator controller: floors 0 to 3 =====
; Memory map:
;   2500h = current floor
;   2501h = requested floor
;   2502h = state: 0 stopped, 1 moving up, 2 moving down, 3 invalid
; Registers:
;   A = requested floor (from port 100)
;   B = current floor
;   H = last floor (3), so 0 to 3 are valid


start:  in 100            ; Set the input port to 100 , in will be the requested Floor , 2501h
        mvi B, 00H	                  ;B will store the current floor
	mvi h,3h
	cmp h
	jz ok             ; A = 3: jump to the call
	jnc notValid      ; A > 3: jump to notValid
ok:	call valid        ; A < 3 falls through to here

valid:  cmp B
        jz eq
	jnc gt
	jc  ls

	eq:	STA 2501h                 ;we stored the requested floor
		mov A,B			  ;we store the current floor						
		STA 2500h
		mvi A,0                   ;we setted state=0(stopped)
		STA 2502h
		hlt
	
	gt:     STA 2501h                 ;we stored the requested floor
		mov A,B			  ;we store the current floor
		STA 2500h	   
        	mvi A,1                   ;we setted state=1(moving up)
		STA 2502h
		hlt

	ls:     STA 2501h                 ;we stored the requested floor
		mov A,B			  ;we store the current floor
		STA 2500h	   
        	mvi A,2                   ;we setted state=2(moving down)
		STA 2502h 
		hlt

notValid:	STA 2501h                 ;we stored the requested floor
		mov A,B			  ;we store the current floor						
		STA 2500h
		mvi A,3                   ;we setted state=3(invalid)
		STA 2502h 
		hlt		    
