; ---------------------------------------------------------------------------
; Monitor (Object)
; ---------------------------------------------------------------------------

; dynamic object variables

; =============== S U B R O U T I N E =======================================

Obj_Monitor:

		; init
		move.l	#Map_Monitor,mappings_addr(a0)
		move.w	#make_art_tile(ArtTile_Monitors,0,FALSE),art_tile(a0)
		ori.b	#bit2mask(render_flags.level),render_flags(a0)			; use screen coordinates
		move.l	#makeLongBW(32/2,28/2,priority_3),height_pixels(a0)		; set height, width and priority

		; check broken
		move.w	respawn_addr(a0),d0						; get address in respawn table
		beq.s	.notbroken							; if it's zero, it isn't remembered
		movea.w	d0,a2								; load address into a2
		btst	#0,(a2)								; is this monitor broken?
		beq.s	.notbroken							; if not, branch

		; set broken
		move.b	#$B,mapping_frame(a0)						; use 'broken monitor' frame

		; draw
		lea	(Sprite_OnScreen_Test).w,a1
		move.l	a1,code_addr(a0)
		jmp	(a1)
; ---------------------------------------------------------------------------

.notbroken
		move.w	#makeWord(30/2,30/2),y_radius(a0)				; set y_radius and x_radius
		move.b	#collision_type.npc.monitor,collision_type(a0)			; set monitor collision type
		move.w	#makeWord(32/2,32/2),collision_height(a0)			; set height and width collision
		move.b	subtype.byte(a0),anim(a0)					; subtype determines what powerup is inside
		move.l	#.main,code_addr(a0)

.main
		bsr.s	Monitor_Fall

		; solid
		moveq	#$B,d1
		add.b	width_pixels(a0),d1						; monitor's width
		moveq	#0,d2
		move.b	height_pixels(a0),d2
		move.w	d2,d3								; monitor's height
		addq.w	#1,d3
		move.w	x_pos(a0),d4

		; check p1
		lea	(Player_1).w,a1							; a1=character
		moveq	#p1_standing_bit,d6
		bsr.s	SolidObject_Monitor_SonicKnux

		; anim
		lea	Ani_Monitor(pc),a1
		jsr	(Animate_SpriteNoSST).w

		; draw
		jmp	(Sprite_OnScreen_Test_Collision).w

; =============== S U B R O U T I N E =======================================

Monitor_Fall:
		tst.b	routine_secondary(a0)						; player hit the monitor from below?
		beq.s	.return								; if not, return
		btst	#render_flags.y_flip,render_flags(a0)				; is monitor upside down?
		bne.s	.upsidedown							; if so, branch

		; upside up
		jsr	(MoveSprite).w
		tst.w	y_vel(a0)							; is monitor moving up?
		bmi.s	.return								; if so, return
		jsr	(ObjCheckFloorDist).w
		tst.w	d1								; is monitor in the ground?
		beq.s	.ingroundup							; if so, branch
		bpl.s	.return								; if not, return

.ingroundup
		add.w	d1,y_pos(a0)							; move monitor out of the ground
		clr.w	y_vel(a0)
		clr.b	routine_secondary(a0)						; stop monitor from falling

.return
		rts
; ---------------------------------------------------------------------------

.upsidedown
		jsr	(MoveSprite_ReverseGravity).w
		tst.w	y_vel(a0)							; is monitor moving down?
		bmi.s	.return								; if so, return
		jsr	(ObjCheckCeilingDist).w
		tst.w	d1								; is monitor in the ground (ceiling)?
		beq.s	.ingrounddown							; if so, branch
		bpl.s	.return								; if not, return

.ingrounddown
		sub.w	d1,y_pos(a0)							; move monitor out of the ground
		clr.w	y_vel(a0)
		clr.b	routine_secondary(a0)						; stop monitor from falling
		rts

; =============== S U B R O U T I N E =======================================

SolidObject_Monitor_SonicKnux:
		btst	d6,status(a0)							; is Sonic/Knux standing on the monitor?
		bne.s	Monitor_ChkOverEdge						; if so, branch
		cmpi.b	#AniIDSonAni_Roll,anim(a1)					; is Sonic/Knux in their rolling animation?
		beq.s	Monitor_Fall.return						; if so, return

		; solid
		jmp	(SolidObject_cont).w

; =============== S U B R O U T I N E =======================================

Monitor_ChkOverEdge:
		move.w	d1,d2
		add.w	d2,d2
		btst	#status.player.in_air,status(a1)				; is the character in the air?
		bne.s	.notonmonitor							; if so, branch

		; check if character is standing on
		move.w	x_pos(a1),d0
		sub.w	x_pos(a0),d0
		add.w	d1,d0
		bmi.s	.notonmonitor							; branch, if character is behind the left edge of the monitor
		cmp.w	d2,d0
		blo.s	Monitor_CharStandOn						; branch, if character is not beyond the right edge of the monitor

.notonmonitor

		; if the character isn't standing on the monitor
		bclr	#status.player.on_object,status(a1)				; clear 'on object' bit
		bset	#status.player.in_air,status(a1)				; set 'in air' bit
		bclr	d6,status(a0)							; clear 'standing on' bit for the current character
		moveq	#0,d4
		rts
; ---------------------------------------------------------------------------

Monitor_CharStandOn:
		move.w	d4,d2
		jsr	(MvSonicOnPtfm).w
		moveq	#0,d4
		rts

; =============== S U B R O U T I N E =======================================

Monitor_Break:
		moveq	#standing_mask|pushing_mask,d0					; is someone touching the monitor?
		and.b	status(a0),d0
		beq.s	.spawnicon							; if not, branch
		move.b	d0,d1
		andi.b	#p1_standing|p1_pushing,d1					; is it the main character?
		beq.s	.spawnicon						; if not, branch

		; remove flags
		andi.b	#~( \
			bit2mask(status.player.on_object) | \
			bit2mask(status.player.pushing) \
		),(Player_1+status).w

		; set flag
		ori.b	#bit2mask(status.player.in_air),(Player_1+status).w		; prevent main character from walking in the air

.spawnicon

		; set flags
		andi.b	#( \
			bit2mask(status.npc.x_flip) | \
			bit2mask(status.npc.y_flip) \
		),status(a0)

		; clear
		clr.b	collision_type(a0)						; remove collision

		; create monitor icon
		jsr	(Create_New_Object_3).w
		bne.s	.skipexplosioncreation
		move.l	#Obj_MonitorContents,code_addr(a1)
		move.b	render_flags(a0),render_flags(a1)
		move.w	x_pos(a0),x_pos(a1)						; set icon's position
		move.w	y_pos(a0),y_pos(a1)
		move.b	anim(a0),anim(a1)
		move.b	status(a0),status(a1)

		; create explosion
		jsr	(Create_New_Object_4).w
		bne.s	.skipexplosioncreation
		move.l	#Obj_Explosion.skipanimal,code_addr(a1)
		move.w	x_pos(a0),x_pos(a1)						; set explosion's position
		move.w	y_pos(a0),y_pos(a1)

.skipexplosioncreation
		move.w	respawn_addr(a0),d0						; get address in respawn table
		beq.s	.notremembered							; if it's zero, it isn't remembered
		movea.w	d0,a2								; load address into a2
		bset	#0,(a2)								; mark monitor as destroyed

.notremembered
		move.b	#$A,anim(a0)							; display 'broken' animation
		move.l	#Monitor_Animate,code_addr(a0)
		jmp	(Draw_Sprite).w
; ---------------------------------------------------------------------------

Monitor_Animate:
		cmpi.b	#$B,mapping_frame(a0)						; is monitor broken?
		bne.s	.notbroken							; if not, branch
		move.l	#Sprite_OnScreen_Test,code_addr(a0)

.notbroken
		lea	Ani_Monitor(pc),a1
		jsr	(Animate_SpriteNoSST).w
		jmp	(Sprite_OnScreen_Test).w

; ---------------------------------------------------------------------------
; Monitor contents (Object)
; ---------------------------------------------------------------------------

; dynamic object variables

; =============== S U B R O U T I N E =======================================

Obj_MonitorContents:

		; init
		move.w	#make_art_tile(ArtTile_Monitors,0,FALSE),art_tile(a0)

		; set screen coordinates and static mapping flag
		ori.b	#( \
			bit2mask(render_flags.level) | \
			bit2mask(render_flags.static_mappings) \
		),render_flags(a0)

		move.l	#makeLongBW(16/2,16/2,priority_3),height_pixels(a0)		; set height, width and priority
		move.l	#.main,code_addr(a0)

		; set move
		move.w	#-$300,y_vel(a0)
		btst	#render_flags.y_flip,render_flags(a0)				; is monitor upside down?
		beq.s	.notflipy							; if not, branch
		neg.w	y_vel(a0)

.notflipy
		moveq	#1,d0
		add.b	anim(a0),d0
		move.b	d0,mapping_frame(a0)
		add.b	d0,d0
		lea	Map_Monitor(pc),a1
		adda.w	(a1,d0.w),a1
		addq.w	#2,a1								; skip the number of sprite tiles
		move.l	a1,mappings_addr(a0)

.main
		bsr.s	MonitorContents_GivePowerup
		jmp	(Draw_Sprite).w
; ---------------------------------------------------------------------------

.waitdel
		subq.w	#1,wait_timer(a0)						; decrement timer
		bmi.s	.delete								; if timer has run out, delete
		jmp	(Draw_Sprite).w
; ---------------------------------------------------------------------------

.delete
		jmp	(Delete_Current_Object).w

; =============== S U B R O U T I N E =======================================

MonitorContents_GivePowerup:
		btst	#render_flags.y_flip,render_flags(a0)				; is monitor upside down?
		bne.s	.flipy								; if so, branch
		tst.w	y_vel(a0)
		bpl.s	.give
		moveq	#$18,d1
		jmp	(MoveSprite_CustomGravity).w
; ---------------------------------------------------------------------------

.flipy
		tst.w	y_vel(a0)
		bmi.s	.give
		moveq	#-$18,d1
		jmp	(MoveSprite_CustomGravity).w
; ---------------------------------------------------------------------------

.give
		move.w	#30-1,wait_timer(a0)						; set wait timer for delete
		move.l	#Obj_MonitorContents.waitdel,code_addr(a0)

		; give powerup
		lea	(Player_1).w,a2							; a2=character
		moveq	#0,d0
		move.b	anim(a0),d0
		add.w	d0,d0								; multiply by 4
		add.w	d0,d0
		jmp	.index(pc,d0.w)
; ---------------------------------------------------------------------------

.index
		bra.s	Monitor_Give_Eggman						; 0
		rts									; align
		bra.s	Monitor_Give_Eggman						; 2
		rts									; align
		bra.s	Monitor_Give_Eggman						; 4
		rts									; align
		bra.w	Monitor_Give_Rings						; 6
		bra.s	Monitor_Give_SpeedShoes						; 8
		rts									; align
		bra.s	Monitor_Give_Fire_Shield					; A
		rts									; align
		bra.s	Monitor_Give_Lightning_Shield					; C
		rts									; align
		bra.s	Monitor_Give_Bubble_Shield					; E
		rts									; align
		bra.w	Monitor_Give_Invincibility					; 10
; ---------------------------------------------------------------------------

Monitor_Give_Eggman:									; 12
		movea.w	a2,a1								; load player to a1
		jmp	Touch_ChkHurt3(pc)
; ---------------------------------------------------------------------------

Monitor_Give_Rings:
		moveq	#10,d0								; add 10 rings
		jmp	(AddRings).w
; ---------------------------------------------------------------------------

Monitor_Give_SpeedShoes:

		; set
		bset	#status_secondary.speed_shoes,status_secondary(a2)
		move.b	#(20*60)/8,speed_shoes_timer(a2)

		; set player speed
		lea	(Max_speed).w,a4
		move.w	#$C00,Max_speed-Max_speed(a4)					; set max speed
		move.w	#$18,Acceleration-Max_speed(a4)					; set acceleration
		move.w	#$80,Deceleration-Max_speed(a4)					; set deceleration
		music	mus_Speedup,1							; speed up the music
; ---------------------------------------------------------------------------

Monitor_Give_Fire_Shield:

		; remove shields flags
		andi.b	#~( \
			bit2mask(status_secondary.shield) | \
			bit2mask(status_secondary.lightning_shield) | \
			bit2mask(status_secondary.bubble_shield) \
		),status_secondary(a2)

		; set
		bset	#status_secondary.shield,status_secondary(a2)
		bset	#status_secondary.fire_shield,status_secondary(a2)
		bne.s	.sfx								; if the player already has a fire shield, branch
		move.l	#Obj_FireShield,(Shield+code_addr).w

.sfx
		sfx	sfx_FireShield, 1
; ---------------------------------------------------------------------------

Monitor_Give_Lightning_Shield:

		; remove shields flags
		andi.b	#~( \
			bit2mask(status_secondary.shield) | \
			bit2mask(status_secondary.fire_shield) | \
			bit2mask(status_secondary.bubble_shield) \
		),status_secondary(a2)

		; set
		bset	#status_secondary.shield,status_secondary(a2)
		bset	#status_secondary.lightning_shield,status_secondary(a2)
		bne.s	.sfx								; if the player already has a lightning shield, branch
		move.l	#Obj_LightningShield,(Shield+code_addr).w

.sfx
		sfx	sfx_LightningShield, 1
; ---------------------------------------------------------------------------

Monitor_Give_Bubble_Shield:

		; remove shields flags
		andi.b	#~( \
			bit2mask(status_secondary.shield) | \
			bit2mask(status_secondary.fire_shield) | \
			bit2mask(status_secondary.lightning_shield) \
		),status_secondary(a2)

		; set
		bset	#status_secondary.shield,status_secondary(a2)
		bset	#status_secondary.bubble_shield,status_secondary(a2)
		bne.s	.sfx								; if the player already has a bubble shield, branch
		move.l	#Obj_BubbleShield,(Shield+code_addr).w

.sfx
		sfx	sfx_BubbleShield, 1
; ---------------------------------------------------------------------------

Monitor_Give_Invincibility:

		; set
		move.b	#(20*60)/8,invincibility_timer(a2)				; set invincibility timer
		bset	#status_secondary.invincible,status_secondary(a2)
		bne.s	.return								; if the player is already invincible, branch
		tst.b	(Music_results_flag).w						; don't change music if level is end
		bne.s	.skipmusic
		tst.b	(Boss_flag).w
		bne.s	.skipmusic							; branch if in a boss fight
		cmpi.b	#12,air_left(a2)
		bls.s	.skipmusic							; branch if countdown has started
		music	mus_Invincible							; if invincible, play invincibility music

.skipmusic
		move.l	#Obj_Invincibility,(Invincibility_stars+code_addr).w

.return
		rts
; ---------------------------------------------------------------------------

		; mappings
		include "Objects/Main/Monitor/Object Data/Anim - Monitor.asm"
		include "Objects/Main/Monitor/Object Data/Map - Monitor.asm"
