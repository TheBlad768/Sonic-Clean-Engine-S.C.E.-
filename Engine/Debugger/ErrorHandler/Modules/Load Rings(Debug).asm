; ---------------------------------------------------------------
; Debug
; ---------------------------------------------------------------

; =============== S U B R O U T I N E =======================================

Load_Rings_RaiseError:

		; check
		cmpa.w	#Ring_status_table,a2
		blo.s	.error
		cmpa.w	#Ring_status_table_end,a2
		blo.w	.return

.error

		; debug
		RaiseError "Ring status table overflow", .console(pc)

.console
		Console.WriteLine "It looks like you added too many%<_f_endl>rings!%<_f_endl>"
		Console.WriteLine "%<_f_pal1>Ring table current: %<_f_pal2>%<.l a2>"
		Console.WriteLine "%<_f_pal1>Ring table start:   %<_f_pal2>%<.l #Ring_status_table>"
		Console.WriteLine "%<_f_pal1>Ring table end:     %<_f_pal2>%<.l #Ring_status_table_end>"

.return
		rts

; =============== S U B R O U T I N E =======================================

RingTouchResponse_RaiseError:

		; check
		move.w	(a2),d0
		cmp.w	(Screen_X_wrap_value).w,d0					; check ring's x_pos
		bhs.s	.x
		move.w	2(a2),d0
		cmp.w	(Screen_Y_wrap_value).w,d0					; check ring's y_pos
		blo.w	.return

		; debug

.y
		RaiseError "Ring y position is corrupted", .console(pc)

.x
		RaiseError "Ring x position is corrupted", .console(pc)

.console
		Console.WriteLine "It seems you have a corrupted ring!%<_f_endl>"
		Console.WriteLine "%<_f_pal1>Ring ROM current:    %<_f_pal2>%<.l a2>"
		Console.WriteLine "%<_f_pal1>Ring x position:     %<_f_pal2>%<.w (a2)>"
		Console.WriteLine "%<_f_pal1>Ring y position:     %<_f_pal2>%<.w 2(a2)>%<_f_endl>"
		Console.WriteLine "%<_f_pal1>Screen x wrap value: %<_f_pal2>%<.w Screen_X_wrap_value>"
		Console.WriteLine "%<_f_pal1>Screen y wrap value: %<_f_pal2>%<.w Screen_Y_wrap_value>"

.return
		rts

; =============== S U B R O U T I N E =======================================

RingTouchResponse_Consume_RaiseError:

		; check
		cmpa.w	#Ring_consumption_list_end,a1
		blo.w	.return

		; debug
		RaiseError "Ring consumption list overflow", .console(pc)

.console
		Console.WriteLine "It seems you have collected too many%<_f_endl>rings at once!%<_f_endl>"
		Console.WriteLine "%<_f_pal1>Ring list current: %<_f_pal2>%<.l a3>"
		Console.WriteLine "%<_f_pal1>Ring list start:   %<_f_pal2>%<.l #Ring_consumption_list>"
		Console.WriteLine "%<_f_pal1>Ring list end:     %<_f_pal2>%<.l #Ring_consumption_list_end>"

.return
		rts
