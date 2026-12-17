; ---------------------------------------------------------------------------
; Path Swapper (Object)
; ---------------------------------------------------------------------------

; dynamic object variables

	dsset animations_addr								; pretend we're in the RAM

; players
pathswap.p1_passed			ds.b 1						; Sonic's passed flag (1 byte)
					ds.b 1						; Tails's passed flag (1 byte)

; main
pathswap.range				ds.w 1						; (2 bytes)

	dsreset										; stop pretending and reset the program counter

; =============== S U B R O U T I N E =======================================

Obj_PathSwap:

		; init
		move.l	#Map_PathSwap,mappings_addr(a0)
		move.w	#make_art_tile(ArtTile_Ring,1,FALSE),art_tile(a0)
		ori.b	#bit2mask(render_flags.level),render_flags(a0)			; use screen coordinates
		move.l	#makeLongBW(128/2,128/2,priority_5),height_pixels(a0)		; set height, width and priority

		; check
		move.b	subtype.byte(a0),d0
		btst	#2,d0
		beq.s	PathSwap_CheckX

		; vertical
		andi.w	#7,d0
		move.b	d0,mapping_frame(a0)
		andi.w	#3,d0
		add.w	d0,d0
		move.w	word_1CD34(pc,d0.w),pathswap.range(a0)
		move.w	y_pos(a0),d1
		lea	(Player_1).w,a1							; a1=character
		cmp.w	y_pos(a1),d1
		bhs.s	loc_1CD16
		st	pathswap.p1_passed(a0)

loc_1CD16:

		; next
		lea	PathSwap_MainY(pc),a1
		move.l	a1,code_addr(a0)
		jmp	(a1)
; ---------------------------------------------------------------------------

word_1CD34:
		dc.w $20	; 0
		dc.w $40	; 1
		dc.w $80	; 2
		dc.w $100	; 3
; ---------------------------------------------------------------------------

PathSwap_CheckX:
		andi.w	#3,d0
		move.b	d0,mapping_frame(a0)
		add.w	d0,d0
		move.w	word_1CD34(pc,d0.w),pathswap.range(a0)
		move.w	x_pos(a0),d1
		lea	(Player_1).w,a1							; a1=character
		cmp.w	x_pos(a1),d1
		bhs.s	loc_1CD70
		move.b	#1,pathswap.p1_passed(a0)

loc_1CD70:
		move.l	#PathSwap_MainX,code_addr(a0)

; =============== S U B R O U T I N E =======================================

PathSwap_MainX:
		tst.w	(Debug_placement_mode).w					; is debug mode on?
		bne.s	loc_1CDAC							; if yes, branch
		move.w	x_pos(a0),d1
		lea	pathswap.p1_passed(a0),a2
		lea	(Player_1).w,a1							; a1=character
		bsr.s	sub_1CDDA
		jmp	(Delete_Sprite_If_Not_In_Range).w
; ---------------------------------------------------------------------------

loc_1CDAC:
		jmp	(Sprite_OnScreen_Test).w

; =============== S U B R O U T I N E =======================================

sub_1CDDA:
		tst.b	(a2)+
		bne.s	PathSwap_MainX_Alt
		cmp.w	x_pos(a1),d1
		bhi.s	locret_1CE6A
		st	-1(a2)
		move.w	y_pos(a0),d2
		move.w	d2,d3
		move.w	pathswap.range(a0),d4
		sub.w	d4,d2
		add.w	d4,d3
		move.w	y_pos(a1),d4
		cmp.w	d2,d4
		blt.s	locret_1CE6A
		cmp.w	d3,d4
		bge.s	locret_1CE6A
		move.b	subtype.byte(a0),d0
		bpl.s	loc_1CE1C
		btst	#status.player.in_air,status(a1)				; is the player in the air?
		bne.s	locret_1CE6A							; if yes, branch

loc_1CE1C:
		move.w	x_pos(a1),d2
		sub.w	d1,d2
		bhs.s	loc_1CE26
		neg.w	d2

loc_1CE26:
		cmpi.w	#$40,d2
		bhs.s	locret_1CE6A
		btst	#render_flags.x_flip,render_flags(a0)
		bne.s	loc_1CE54
		move.w	#makeWord($C,$D),top_solid_bit(a1)
		btst	#3,d0
		beq.s	loc_1CE54
		move.w	#makeWord($E,$F),top_solid_bit(a1)

loc_1CE54:
		andi.w	#drawing_mask,art_tile(a1)
		btst	#5,d0
		beq.s	locret_1CE6A
		ori.w	#high_priority,art_tile(a1)

locret_1CE6A:
		rts

; =============== S U B R O U T I N E =======================================

PathSwap_MainX_Alt:
		cmp.w	x_pos(a1),d1
		bls.s	locret_1CEF0
		clr.b	-1(a2)
		move.w	y_pos(a0),d2
		move.w	d2,d3
		move.w	pathswap.range(a0),d4
		sub.w	d4,d2
		add.w	d4,d3
		move.w	y_pos(a1),d4
		cmp.w	d2,d4
		blt.s	locret_1CEF0
		cmp.w	d3,d4
		bge.s	locret_1CEF0
		move.b	subtype.byte(a0),d0
		bpl.s	loc_1CEA8
		btst	#status.player.in_air,status(a1)				; is the player in the air?
		bne.s	locret_1CEF0							; if yes, branch

loc_1CEA8:
		move.w	x_pos(a1),d2
		sub.w	d1,d2
		bhs.s	loc_1CEB2
		neg.w	d2

loc_1CEB2:
		cmpi.w	#$40,d2
		bhs.s	locret_1CEF0
		btst	#render_flags.x_flip,render_flags(a0)
		bne.s	loc_1CEDE
		move.w	#makeWord($C,$D),top_solid_bit(a1)
		btst	#4,d0
		beq.s	loc_1CEDE
		move.w	#makeWord($E,$F),top_solid_bit(a1)

loc_1CEDE:
		andi.w	#drawing_mask,art_tile(a1)
		btst	#6,d0
		beq.s	locret_1CEF0
		ori.w	#high_priority,art_tile(a1)

locret_1CEF0:
		rts

; =============== S U B R O U T I N E =======================================

PathSwap_MainY:
		tst.w	(Debug_placement_mode).w					; is debug mode on?
		bne.s	loc_1CF14							; if yes, branch
		move.w	y_pos(a0),d1
		lea	pathswap.p1_passed(a0),a2
		lea	(Player_1).w,a1							; a1=character
		bsr.s	sub_1CF42
		jmp	(Delete_Sprite_If_Not_In_Range).w
; ---------------------------------------------------------------------------

loc_1CF14:
		jmp	(Sprite_OnScreen_Test).w

; =============== S U B R O U T I N E =======================================

sub_1CF42:
		tst.b	(a2)+
		bne.s	PathSwap_MainY_Alt
		cmp.w	y_pos(a1),d1
		bhi.s	locret_1CFD2
		st	-1(a2)
		move.w	x_pos(a0),d2
		move.w	d2,d3
		move.w	pathswap.range(a0),d4
		sub.w	d4,d2
		add.w	d4,d3
		move.w	x_pos(a1),d4
		cmp.w	d2,d4
		blt.s	locret_1CFD2
		cmp.w	d3,d4
		bge.s	locret_1CFD2
		move.b	subtype.byte(a0),d0
		bpl.s	loc_1CF84
		btst	#status.player.in_air,status(a1)				; is the player in the air?
		bne.s	locret_1CFD2							; if yes, branch

loc_1CF84:
		move.w	y_pos(a1),d2
		sub.w	d1,d2
		bhs.s	loc_1CF8E
		neg.w	d2

loc_1CF8E:
		cmpi.w	#$40,d2
		bhs.s	locret_1CFD2
		btst	#render_flags.x_flip,render_flags(a0)
		bne.s	loc_1CFBC
		move.w	#makeWord($C,$D),top_solid_bit(a1)
		btst	#3,d0
		beq.s	loc_1CFBC
		move.w	#makeWord($E,$F),top_solid_bit(a1)

loc_1CFBC:
		andi.w	#drawing_mask,art_tile(a1)
		btst	#5,d0
		beq.s	locret_1CFD2
		ori.w	#high_priority,art_tile(a1)

locret_1CFD2:
		rts

; =============== S U B R O U T I N E =======================================

PathSwap_MainY_Alt:
		cmp.w	y_pos(a1),d1
		bls.s	locret_1D058
		clr.b	-1(a2)
		move.w	x_pos(a0),d2
		move.w	d2,d3
		move.w	pathswap.range(a0),d4
		sub.w	d4,d2
		add.w	d4,d3
		move.w	x_pos(a1),d4
		cmp.w	d2,d4
		blt.s	locret_1D058
		cmp.w	d3,d4
		bge.s	locret_1D058
		move.b	subtype.byte(a0),d0
		bpl.s	loc_1D010
		btst	#status.player.in_air,status(a1)				; is the player in the air?
		bne.s	locret_1D058							; if yes, branch

loc_1D010:
		move.w	y_pos(a1),d2
		sub.w	d1,d2
		bhs.s	loc_1D01A
		neg.w	d2

loc_1D01A:
		cmpi.w	#$40,d2
		bhs.s	locret_1D058
		btst	#render_flags.x_flip,render_flags(a0)
		bne.s	loc_1D046
		move.w	#makeWord($C,$D),top_solid_bit(a1)
		btst	#4,d0
		beq.s	loc_1D046
		move.w	#makeWord($E,$F),top_solid_bit(a1)

loc_1D046:
		andi.w	#drawing_mask,art_tile(a1)
		btst	#6,d0
		beq.s	locret_1D058
		ori.w	#high_priority,art_tile(a1)

locret_1D058:
		rts
; ---------------------------------------------------------------------------

		; mappings
		include "Objects/Main/Path Swap/Object Data/Map - Path Swap.asm"
