; ---------------------------------------------------------------
; Debug
; ---------------------------------------------------------------

; =============== S U B R O U T I N E =======================================

VInt_DrawLevel_RaiseError:

		; check
		cmpa.w	#Plane_buffer_end,a0
		blo.w	.return

		; debug
		RaiseError "Plane buffer overflow", .console(pc)

.console
		Console.WriteLine "It seems like there is too much%<_f_endl>data in the plane buffer!%<_f_endl>"
		Console.WriteLine "%<_f_pal1>Plane buffer current: %<_f_pal2>%<.l a0>"
		Console.WriteLine "%<_f_pal1>Plane buffer start:   %<_f_pal2>%<.l #Plane_buffer>"
		Console.WriteLine "%<_f_pal1>Plane buffer end:     %<_f_pal2>%<.l #Plane_buffer_end>"

.return
		rts
