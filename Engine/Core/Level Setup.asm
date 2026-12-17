; ---------------------------------------------------------------------------
; Level setup
; ---------------------------------------------------------------------------
;
; Used:
; d7 = Plane base address (.w)
; a0 = Plane buffer (.l)
; a2 = Block address (.l)
; a3 = Layout address (.l)
;
; don't overwrite these registers!

; =============== S U B R O U T I N E =======================================

Level_Setup:

.level_size	:= $1000

		; set
		move.w	#.level_size-1,(Screen_Y_wrap_value).w
		move.w	#(.level_size-1)&$FFF0,(Camera_Y_pos_mask).w
		move.w	#((.level_size-1)>>(6-1))&$FFFE,(Layout_row_index_mask).w	; set layout y size: $FFF

		; next
		move.w	(Camera_X_pos).w,(Camera_X_pos_copy).w
		move.w	(Camera_Y_pos).w,(Camera_Y_pos_copy).w
		lea	(Plane_buffer).w,a0
		movea.l	(Level_data_addr_RAM.16x16RAM).w,a2
		movea.l	(Level_layout_main_addr_FG_ROM).w,a3
		move.w	#VRAM_Plane_A_Name_Table,d7					; PNT A base: $C000

		; check
		move.l	(Level_data_addr_RAM.ScreenInit).w,d0
		beq.s	.sskip								; if zero, branch
		movea.l	d0,a1
		jsr	(a1)

.sskip
		movea.l	(Level_layout_main_addr_BG_ROM).w,a3
		move.w	#VRAM_Plane_B_Name_Table,d7					; PNT B base: $E000

		; check
		move.l	(Level_data_addr_RAM.BackgroundInit).w,d0
		beq.s	.bskip								; if zero, branch
		movea.l	d0,a1
		jsr	(a1)

.bskip
		move.w	(Camera_Y_pos_copy).w,(V_scroll_value).w
		move.w	(Camera_Y_pos_BG_copy).w,(V_scroll_value_BG).w

	if DEBUG_DrawLevel
		; RaiseError is only available in DEBUG builds
		ifdebug	jsr	(VInt_DrawLevel_RaiseError).l				; raise an error if there is plane buffer overflow
	endif

		rts

; ---------------------------------------------------------------------------
; Level events
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================

Level_Events:
		move.w	(Camera_X_pos).w,(Camera_X_pos_copy).w
		move.w	(Camera_Y_pos).w,(Camera_Y_pos_copy).w
		lea	(Plane_buffer).w,a0
		movea.l	(Level_data_addr_RAM.16x16RAM).w,a2
		movea.l	(Level_layout_main_addr_FG_ROM).w,a3
		move.w	#VRAM_Plane_A_Name_Table,d7					; PNT A base: $C000

		; check
		move.l	(Level_data_addr_RAM.ScreenEvent).w,d0
		beq.s	.sskip								; if zero, branch
		movea.l	d0,a1
		jsr	(a1)

.sskip
		movea.l	(Level_layout_main_addr_BG_ROM).w,a3
		move.w	#VRAM_Plane_B_Name_Table,d7					; PNT B base: $E000

		; check
		move.l	(Level_data_addr_RAM.BackgroundEvent).w,d0
		beq.s	.bskip								; if zero, branch
		movea.l	d0,a1
		jsr	(a1)

.bskip
		move.w	(Camera_Y_pos_copy).w,(V_scroll_value).w
		move.w	(Camera_Y_pos_BG_copy).w,(V_scroll_value_BG).w

	if DEBUG_DrawLevel
		; RaiseError is only available in DEBUG builds
		ifdebug	jsr	(VInt_DrawLevel_RaiseError).l				; raise an error if there is plane buffer overflow
	endif

		rts
