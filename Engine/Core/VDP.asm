; ---------------------------------------------------------------------------
; VDP init
; ---------------------------------------------------------------------------

VDP_register_values: vdplistheader
		dc.w regMode1(HINT_OFF|HVLATCH_OFF)					; H-int disabled
.display
		dc.w regMode2(DISPLAY_OFF|VINT_ON|DMA_ON|V30_OFF|MODE_GEN)		; V-int enabled, display blanked, DMA enabled, 224 line display
		dc.w regPlaneA(VRAM_Plane_A_Name_Table)					; scroll A PNT base $C000
		dc.w regWindow(VRAM_Window_Name_Table)					; window PNT base $C000
		dc.w regPlaneB(VRAM_Plane_B_Name_Table)					; scroll B PNT base $E000
		dc.w regSprite(VRAM_Sprite_Attribute_Table)				; sprite attribute table base $D400
		dc.w regBaseSprite(SPRITES_LOW)						; sprite Pattern Generator Base Address: low 64KB VRAM
		dc.w regBGColor(0,0)							; backdrop color is color 0 of the first palette line
		dc.w regMode4HScroll(0)							; mode 4 horizontal scrolling: 0
		dc.w regMode4VScroll(0)							; mode 4 vertical scrolling: 0
		dc.w regHIntLine(0)							; default H-int register
		dc.w regMode3(EXINT_OFF|VSCROLL_FULL|HSCROLL_FULL)			; full-screen vertical and horizontal scrolling
		dc.w regMode4(MODE_H40|SHADOWHILITE_OFF|INTERLACE_OFF)			; 40 cell wide display, no interlace
		dc.w regScroll(VRAM_Horiz_Scroll_Table)					; horizontal scroll table base $F000
		dc.w regBasePlane(PLANE_B_LOW|PLANE_A_LOW)				; nametable Pattern Generator Base Address: low 64KB VRAM
		dc.w regAutoIncr(2)							; VDP auto increment is 2
		dc.w regPlaneSize(64,32)						; scroll planes are 64x32 cells (512x256)
		dc.w regWindowHLoc(DOCK_LEFT,0)						; window horizontal position
		dc.w regWindowVLoc(DOCK_TOP,0)						; window vertical position
		dc.w regDMALenLow($FFFF)						; DMA length counter $FFFF
		dc.w regDMALenHigh($FFFF)						; see above
		dc.w regDMASrcLow(0)							; DMA source address 0
		dc.w regDMASrcMid(0)							; see above
		dc.w regDMASrcHigh(FILL_FLAG,0)						; see above + VRAM fill mode
VDP_register_values_end

; =============== S U B R O U T I N E =======================================

Init_VDP:

		; set VDP registers
		lea	VDP_register_values(pc),a1
		bsr.s	Load_VDP							; a6 now has a VDP control address do not overwrite this register
		move.w	VDP_register_values.display(pc),(VDP_reg_1_command).w
		move.w	#regHIntLine(screen_height-1),(H_int_counter_command).w

		; clear data
		lea	VDP_control_port-VDP_control_port(a6),a5			; load VDP control address to a5
		lea	VDP_data_port-VDP_control_port(a5),a6				; load VDP data address to a6
		moveq	#0,d0

		; clear vertical scrolling
		move.l	#vdpComm(0,VSRAM,WRITE),VDP_control_port-VDP_control_port(a5)
		move.l	d0,VDP_data_port-VDP_data_port(a6)				; foreground and background
		move.l	d0,(V_scroll_value).w
		move.l	d0,(H_scroll_value).w

		; clear palette
		move.l	#vdpComm(0,CRAM,WRITE),VDP_control_port-VDP_control_port(a5)
		moveq	#bytesToXcnt(64,8),d1

.clrCRAM

	rept 8/2
		move.l	d0,VDP_data_port-VDP_data_port(a6)
	endr

		dbf	d1,.clrCRAM							; clear the CRAM

		; clear VRAM
		dmaFillVRAM 0,0,$10000							; clear entire VRAM
		rts

; ---------------------------------------------------------------------------
; VDP load
; ---------------------------------------------------------------------------
;
; Input:
; d0 = number of VDP registers
; a1 = VDP registers list

; =============== S U B R O U T I N E =======================================

Load_VDP:
		lea	(VDP_control_port).l,a6						; load VDP control address to a6

		; load
		move.w	(a1)+,d0							; get number of VDP registers
		bmi.s	.exit								; branch, if no VDP registers in list

		; check odd
		lsr.w	d0								; division by 2
		blo.s	.loop								; branch, if the value is odd

		; even value
		move.w	(a1)+,VDP_control_port-VDP_control_port(a6)
		dbf	d0,.loop

.exit
		rts
; ---------------------------------------------------------------------------

.loop

		; odd value
		move.l	(a1)+,VDP_control_port-VDP_control_port(a6)
		dbf	d0,.loop
		rts

; ---------------------------------------------------------------------------
; Disable display
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================

Disable_Display:
		moveq	#signextendB(~DISPLAY_ON),d0
		and.w	(VDP_reg_1_command).w,d0
		move.w	d0,(VDP_control_port).l
		rts

; ---------------------------------------------------------------------------
; Enable display
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================

Enable_Display:
		moveq	#DISPLAY_ON,d0
		or.w	(VDP_reg_1_command).w,d0
		move.w	d0,(VDP_control_port).l
		rts
