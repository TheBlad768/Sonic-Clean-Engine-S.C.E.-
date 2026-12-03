; ---------------------------------------------------------------------------
; Move sprite subroutine
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================

MoveSprite:
		movem.w	x_vel(a0),d0/d2							; load xy speed
		asl.l	#8,d0								; shift velocity to line up with the middle 16 bits of the 32-bit position
		asl.l	#8,d2								; shift velocity to line up with the middle 16 bits of the 32-bit position
		add.l	d0,x_pos(a0)							; add to x-axis position ; note this affects the subpixel position x_sub(a0) = 2+x_pos(a0)
		add.l	d2,y_pos(a0)							; add to y-axis position ; note this affects the subpixel position y_sub(a0) = 2+y_pos(a0)
		addi.w	#$38,y_vel(a0)							; increase vertical speed (apply gravity)
		rts

; =============== S U B R O U T I N E =======================================

MoveSprite_TestGravity:
		tst.b	(Reverse_gravity_flag).w					; are we in reverse gravity mode?
		beq.s	MoveSprite							; if not, branch

MoveSprite_ReverseGravity:
		movem.w	x_vel(a0),d0/d2							; load xy speed
		asl.l	#8,d0								; shift velocity to line up with the middle 16 bits of the 32-bit position
		neg.l	d2								; reverse it
		asl.l	#8,d2								; shift velocity to line up with the middle 16 bits of the 32-bit position
		add.l	d0,x_pos(a0)							; add to x-axis position ; note this affects the subpixel position x_sub(a0) = 2+x_pos(a0)
		add.l	d2,y_pos(a0)							; add to y-axis position ; note this affects the subpixel position y_sub(a0) = 2+y_pos(a0)
		addi.w	#$38,y_vel(a0)							; increase vertical speed (apply gravity)
		rts

; =============== S U B R O U T I N E =======================================

MoveSprite2:
		movem.w	x_vel(a0),d0/d2							; load xy speed
		asl.l	#8,d0								; shift velocity to line up with the middle 16 bits of the 32-bit position
		asl.l	#8,d2								; shift velocity to line up with the middle 16 bits of the 32-bit position
		add.l	d0,x_pos(a0)							; add to x-axis position ; note this affects the subpixel position x_sub(a0) = 2+x_pos(a0)
		add.l	d2,y_pos(a0)							; add to y-axis position ; note this affects the subpixel position y_sub(a0) = 2+y_pos(a0)
		rts

; =============== S U B R O U T I N E =======================================

MoveSprite2_TestGravity:
		tst.b	(Reverse_gravity_flag).w					; are we in reverse gravity mode?
		beq.s	MoveSprite2							; if not, branch

MoveSprite2_ReverseGravity:
		movem.w	x_vel(a0),d0/d2							; load xy speed
		asl.l	#8,d0								; shift velocity to line up with the middle 16 bits of the 32-bit position
		neg.l	d2								; reverse it
		asl.l	#8,d2								; shift velocity to line up with the middle 16 bits of the 32-bit position
		add.l	d0,x_pos(a0)							; add to x-axis position ; note this affects the subpixel position x_sub(a0) = 2+x_pos(a0)
		add.l	d2,y_pos(a0)							; add to y-axis position ; note this affects the subpixel position y_sub(a0) = 2+y_pos(a0)
		rts

; =============== S U B R O U T I N E =======================================

MoveSprite_LightGravity:
		moveq	#$20,d1								; set vertical speed

MoveSprite_CustomGravity:
		movem.w	x_vel(a0),d0/d2							; load xy speed
		asl.l	#8,d0								; shift velocity to line up with the middle 16 bits of the 32-bit position
		asl.l	#8,d2								; shift velocity to line up with the middle 16 bits of the 32-bit position
		add.l	d0,x_pos(a0)							; add to x-axis position ; note this affects the subpixel position x_sub(a0) = 2+x_pos(a0)
		add.l	d2,y_pos(a0)							; add to y-axis position ; note this affects the subpixel position y_sub(a0) = 2+y_pos(a0)
		add.w	d1,y_vel(a0)							; increase vertical speed (apply gravity)
		rts

; =============== S U B R O U T I N E =======================================

MoveSprite_NormGravity_Parent:
		moveq	#$38,d1								; set vertical speed

MoveSprite_CustomGravity_Parent:
		movem.w	x_vel(a1),d0/d2							; load xy speed
		asl.l	#8,d0								; shift velocity to line up with the middle 16 bits of the 32-bit position
		asl.l	#8,d2								; shift velocity to line up with the middle 16 bits of the 32-bit position
		add.l	d0,x_pos(a1)							; add to x-axis position ; note this affects the subpixel position x_sub(a0) = 2+x_pos(a0)
		add.l	d2,y_pos(a1)							; add to y-axis position ; note this affects the subpixel position y_sub(a0) = 2+y_pos(a0)
		add.w	d1,y_vel(a1)							; increase vertical speed (apply gravity)
		rts

; =============== S U B R O U T I N E =======================================

MoveSprite2_Parent:
		movem.w	x_vel(a1),d0/d2							; load xy speed
		asl.l	#8,d0								; shift velocity to line up with the middle 16 bits of the 32-bit position
		asl.l	#8,d2								; shift velocity to line up with the middle 16 bits of the 32-bit position
		add.l	d0,x_pos(a1)							; add to x-axis position ; note this affects the subpixel position x_sub(a0) = 2+x_pos(a0)
		add.l	d2,y_pos(a1)							; add to y-axis position ; note this affects the subpixel position y_sub(a0) = 2+y_pos(a0)
		rts

; =============== S U B R O U T I N E =======================================

MoveSprite_Reserve:
		movem.w	x_vel(a0),d0/d2							; load xy speed
		asl.l	#8,d0								; shift velocity to line up with the middle 16 bits of the 32-bit position
		asl.l	#8,d2								; shift velocity to line up with the middle 16 bits of the 32-bit position
		add.l	d0,objoff_32(a0)						; add to x-axis position ; note this affects the subpixel position x_sub(a0) = 2+x_pos(a0)
		add.l	d2,objoff_36(a0)						; add to y-axis position ; note this affects the subpixel position y_sub(a0) = 2+y_pos(a0)
		addi.w	#$38,y_vel(a0)							; increase vertical speed (apply gravity)
		rts

; =============== S U B R O U T I N E =======================================

MoveSprite2_Reserve:
		movem.w	x_vel(a0),d0/d2							; load xy speed
		asl.l	#8,d0								; shift velocity to line up with the middle 16 bits of the 32-bit position
		asl.l	#8,d2								; shift velocity to line up with the middle 16 bits of the 32-bit position
		add.l	d0,objoff_32(a0)						; add to x-axis position ; note this affects the subpixel position x_sub(a0) = 2+x_pos(a0)
		add.l	d2,objoff_36(a0)						; add to y-axis position ; note this affects the subpixel position y_sub(a0) = 2+y_pos(a0)
		rts

; =============== S U B R O U T I N E =======================================

MoveSprite_Absolute_Reserve:
		movem.l	objoff_32(a0),d0/d2						; load xy speed
		add.l	d0,x_pos(a0)							; add to x-axis position
		add.l	d2,y_pos(a0)							; add to y-axis position
		addi.l	#$380000,objoff_36(a0)						; increase vertical speed (apply gravity)
		rts

; =============== S U B R O U T I N E =======================================

MoveSprite2_Absolute_Reserve:
		movem.l	objoff_32(a0),d0/d2						; load xy speed
		add.l	d0,x_pos(a0)							; add to x-axis position
		add.l	d2,y_pos(a0)							; add to y-axis position
		rts

; ---------------------------------------------------------------------------
; Cap Object Speed
; Prevents an object from going over a specified speed value.
;
; input variables:
;  d0 = max x velocity
;  d1 = max y velocity
;
;  a0 = object
;
; writes:
;  d0, d1, d2, d3
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================

Obj_CapSpeed:
		move.w	x_vel(a0),d2
		bpl.s	.moving_right

		; going left
		neg.w	d0								; set opposite direction
		cmp.w	d0,d2								; is object's current x velocity lower than max?
		bhs.s	.cap_y								; if yes, branch (skip capping X)
		move.w	d0,d2								; else, cap speed
		bra.s	.cap_y
; ---------------------------------------------------------------------------

.moving_right
		cmp.w	d0,d2								; is object's current x velocity lower than max?
		bls.s	.cap_y								; if yes, branch
		move.w	d0,d2								; else, cap speed

.cap_y
		move.w	y_vel(a0),d3
		bpl.s	.moving_down

		; going up
		neg.w	d1								; set opposite direction
		cmp.w	d1,d3								; is object's current y velocity lower than max?
		bhs.s	.update								; if yes, branch (skip capping Y)
		move.w	d1,d3								; else, cap speed
		bra.s	.update
; ---------------------------------------------------------------------------

.moving_down
		cmp.w	d1,d3								; is object's current y velocity lower than max?
		bls.s	.update								; if yes, branch
		move.w	d1,d3								; else, cap speed

.update

		; update speed
		movem.w	d2-d3,x_vel(a0)
		rts

; ---------------------------------------------------------------------------
; Set indexed velocity
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================

Set_IndexedVelocity:
		move.w	subtype(a0),d1
		add.w	d1,d1								; multiply by 2
		add.w	d1,d0
		move.l	.index(pc,d0.w),x_vel(a0)

		; check flipx
		btst	#render_flags.x_flip,render_flags(a0)
		beq.s	.return
		neg.w	x_vel(a0)

.return
		rts
; ---------------------------------------------------------------------------

.index
		dc.w -$100, -$100	; 0
		dc.w $100, -$100	; 4
		dc.w -$200, -$200	; 8
		dc.w $200, -$200	; C
		dc.w -$300, -$200	; 10
		dc.w $300, -$200	; 14
		dc.w -$200, -$200	; 18
		dc.w 0, -$200		; 1C
		dc.w -$400, -$300	; 20
		dc.w $400, -$300	; 24
		dc.w $300, -$300	; 28
		dc.w -$400, -$300	; 2C
		dc.w $400, -$300	; 30
		dc.w -$200, -$200	; 34
		dc.w $200, -$200	; 38
		dc.w 0, -$100		; 3C
		dc.w -$40, -$700	; 40
		dc.w -$80, -$700	; 44
		dc.w -$180, -$700	; 48
		dc.w -$100, -$700	; 4C
		dc.w -$200, -$700	; 50
		dc.w -$280, -$700	; 54
		dc.w -$300, -$700	; 58
		dc.w 0, -$100		; 5C
		dc.w -$100, -$100	; 60
		dc.w $100, -$100	; 64
		dc.w -$200, -$100	; 68
		dc.w $200, -$100	; 6C
		dc.w -$200, -$200	; 70
		dc.w $200, -$200	; 74
		dc.w -$300, -$200	; 78
		dc.w $300, -$200	; 7C
		dc.w -$300, -$300	; 80
		dc.w $300, -$300	; 84
		dc.w -$400, -$300	; 88
		dc.w $400, -$300	; 8C
		dc.w -$200, -$300	; 90
		dc.w $200, -$300	; 94

; ---------------------------------------------------------------------------
; Stop moving object
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================

Stop_Object:
		clr.l	x_vel(a1)							; clear velocity
		clr.w	ground_vel(a1)							; clear ground velocity
		rts
