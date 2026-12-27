; ---------------------------------------------------------------
; Debug
; ---------------------------------------------------------------

; =============== S U B R O U T I N E =======================================

Load_Objects_RaiseError:

		; check
		cmpa.w	#Object_respawn_table,a3
		blo.s	.error
		cmpa.w	#Object_respawn_table_end,a3
		blo.w	.return

.error

		; debug
		RaiseError "Object respawn table overflow", .console(pc)

.console
		Console.WriteLine "It looks like you added too many%<_f_endl>objects!%<_f_endl>"
		Console.WriteLine "%<_f_pal1>Object table current: %<_f_pal2>%<.l a2>"
		Console.WriteLine "%<_f_pal1>Object table start:   %<_f_pal2>%<.l #Object_respawn_table>"
		Console.WriteLine "%<_f_pal1>Object table end:     %<_f_pal2>%<.l #Object_respawn_table_end>"

.return
		rts
