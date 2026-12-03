; ---------------------------------------------------------------------------
; Level
; ---------------------------------------------------------------------------

Level_VDP: vdplistheader
		dc.w regMode1(HINT_OFF|HVLATCH_OFF)					; disable HInt, HV counter, 8-color mode
		dc.w regPlaneA(VRAM_Plane_A_Name_Table)					; set foreground nametable address
		dc.w regWindow(VRAM_Plane_B_Name_Table)					; set window nametable address
		dc.w regPlaneB(VRAM_Plane_B_Name_Table)					; set background nametable address
		dc.w regBGColor(2,0)							; set background color (line 3; color 0)
		dc.w regMode3(EXINT_OFF|VSCROLL_FULL|HSCROLL_LINE)			; set full-screen vertical scrolling, line horizontal scrolling
		dc.w regMode4(MODE_H40|SHADOWHILITE_OFF|INTERLACE_OFF)			; set 40cell screen size, no interlacing, no s/h
		dc.w regPlaneSize(64,32)						; set 64x32 cell nametable area (512x256)
		dc.w regWindowHLoc(DOCK_LEFT,0)						; set window H position at default
		dc.w regWindowVLoc(DOCK_TOP,0)						; set window V position at default
Level_VDP_end

; =============== S U B R O U T I N E =======================================

LevelScreen:
		bset	#GameModeFlag_TitleCard,(Game_mode).w				; set bit 7 is indicate that we're loading the level
		music	cmd_FadeOut							; fade out music
		jsr	(Clear_KosPlus_Module_Queue).w					; clear KosPlusM PLCs
		ResetDMAQueue								; clear DMA queue
		jsr	(Pal_FadeToBlack).w
		disableInts
		move.l	#VInt,(V_int_addr).w
		move.l	#HInt,(H_int_addr).w
		jsr	(Clear_DisplayData).w
		jsr	(TitleCard_LoadLetters).l
		enableInts
		tst.b	(Last_star_post_hit).w
		beq.s	.notstarpost							; if no starpost was set, branch
		move.w	(Saved_zone_and_act).w,(Current_zone_and_act).w
		move.w	(Saved_apparent_zone_and_act).w,(Apparent_zone_and_act).w

.notstarpost
		clearRAM Object_RAM, Object_RAM_end					; clear the object RAM
		clearRAM Lag_frame_count, Lag_frame_count_end				; clear variables
		clearRAM Camera_RAM, Camera_RAM_end					; clear the camera RAM
		clearRAM Oscillating_variables, Oscillating_variables_end		; clear variables
		lea	Level_VDP(pc),a1
		jsr	(Load_VDP).w							; a6 now has a VDP control address do not overwrite this register
		jsr	(Load_LevelPointer).w						; load level data

	if GameDebug
		btst	#button_C,(Ctrl_1_held).w					; is C button held?
		beq.s	.cnotheld							; if not, branch
		move.w	#regMode4(MODE_H40|SHADOWHILITE_ON|INTERLACE_OFF),VDP_control_port-VDP_control_port(a6)	; set shadow/highlight mode ; warning: don't overwrite a6

.cnotheld
		btst	#button_A,(Ctrl_1_held).w					; is A button held?
		beq.s	.anotheld							; if not, branch
		st	(Debug_mode_flag).w						; enable debug mode

.anotheld
	endif

		move.w	#regHIntLine(gameplay_plane_height-1),(H_int_counter_command).w	; set palette change position (for water)
		move.w	(H_int_counter_command).w,VDP_control_port-VDP_control_port(a6)	; warning: don't overwrite a6

		; load player palette
		lea	(Level_data_addr_RAM.Spal).w,a1					; load Sonic palette
		moveq	#0,d0
		move.b	(a1),d0								; player palette
		move.w	d0,d1
		jsr	(LoadPalette).w							; load player's palette
		move.w	d1,d0
		jsr	(LoadPalette_Immediate).w

		; load main primary art
		lea	(PLC_Main_Primary).l,a5
		jsr	(LoadPLC_Raw_KosPlusM).w

		; next
		jsrb	CheckLevelForWater
		clearRAM Water_palette_line_2, Normal_palette
		tst.b	(Water_flag).w
		beq.s	.notwater
		move.w	#regMode1(HINT_ON|HVLATCH_OFF),VDP_control_port-VDP_control_port(a6)	; H-int enabled ; last use a6 here

.notwater

		; get level music id
		lea	(Level_data_addr_RAM.Music).w,a1				; load music
		moveq	#0,d0
		move.b	(a1),d0
		move.w	d0,(Current_music).w
		jsr	(Play_Music).w							; play music

		; set
		move.l	#VInt_Fade,(V_int_ptr).w					; set VInt pointer
		move.l	#Obj_TitleCard,(Dynamic_object_RAM+(object_size*5)+code_addr).w	; load title card object

.wait
		st	(V_int_flag).w							; set VInt flag
		jsr	(Process_KosPlus_Queue).w
		jsr	(Wait_VSync.skip).w
		jsr	(Process_Objects).w
		jsr	(Render_Sprites).w
		jsr	(Process_KosPlus_Module_Queue).w
		tst.b	(Dynamic_object_RAM+(object_size*5)+titlecard.process).w	; has title card sequence finished?
		bne.s	.wait								; if not, branch
		tst.w	(KosPlus_modules_left).w					; are there any items in the pattern load cue?
		bne.s	.wait								; if yes, branch

		; next
		disableInts
		jsr	(HUD_DrawInitial).l						; init HUD
		enableInts
		jsrb	Get_LevelSizeStart
		jsr	(DeformBgLayer).w
		jsr	(Load_LevelData_Primary).w
		jsr	(Load_LevelData_Secondary).w
		disableInts
		jsr	(Level_Setup).w							; draw level
		enableInts

		; check
		move.l	(Level_data_addr_RAM.AnimateTilesInit).w,d0
		beq.s	.askip
		movea.l	d0,a0
		jsr	(a0)								; animate art init

.askip
		jsr	(Load_Solids).w
		jsrb	Handle_Onscreen_Water_Height
		moveq	#0,d0
		move.w	d0,(Ctrl_1_logical).w
		move.w	d0,(Ctrl_1).w
		move.b	d0,(HUD_RAM.status).w						; clear HUD flag
		move.b	d0,(Update_HUD_timer).w						; clear time counter update flag

		; check
		tst.b	(Last_star_post_hit).w						; are you starting from a starpost?
		bne.s	.starpost							; if yes, branch
		move.w	d0,(Ring_count).w						; clear rings
		move.l	d0,(Timer).w							; clear time
		move.b	d0,(Saved_status_secondary).w
		move.b	d0,(Respawn_table_keep).w

.starpost
		move.b	d0,(Time_over_flag).w
		jsr	(OscillateNumInit).w
		moveq	#1,d0
		move.b	d0,(Ctrl_1_locked).w
		move.b	d0,(Update_HUD_score).w						; update score counter
		move.b	d0,(Update_HUD_ring_count).w					; update rings counter

	if ~~HUDScroll
		move.b	d0,(HUD_RAM.status).w						; load HUD
	endif

		move.b	d0,(Level_started_flag).w
		lea	LevelExtraRender_Data(pc),a1
		jsr	(Load_ExtraRender).w
		move.l	#Load_Objects_Init,(Object_load_addr_RAM).w
		move.l	#Load_Rings_Init,(Rings_manager_addr_RAM).w

		; check water
		tst.b	(Water_flag).w
		beq.s	.notwater2
		move.l	#Obj_WaveSplash,(Wave_Splash+code_addr).w

.notwater2
		bsr.w	SpawnLevelMainSprites
		jsr	(Load_Objects).w
		jsr	(Load_Rings).w
		jsr	(Process_Objects).w
		jsr	(Render_Sprites).w
		jsr	(Animate_Tiles).w
		move.w	#makeWord(16*2,48-1),(Palette_fade_info).w			; set fade info and fade count
		jsr	(Pal_FillBlack).w

		; set wait
		moveq	#22,d0
		move.w	d0,(Palette_fade_timer).w					; time for Pal_FromBlack
		move.w	d0,(Dynamic_object_RAM+(object_size*5)+wait_timer).w		; time for Title Card

		; set
		move.w	#makeWord(~button_start_mask,0),(Ctrl_1).w
		move.l	#VInt_Level,(V_int_ptr).w					; set VInt pointer
		andi.b	#~($80)&$FF,(Last_star_post_hit).w				; clear restore starpost data flag
		bclr	#GameModeFlag_TitleCard,(Game_mode).w				; subtract $80 from mode to end pre-level stuff

.loop
		bsr.w	Pause_Game
		st	(V_int_flag).w							; set VInt flag
		jsr	(Process_KosPlus_Queue).w
		jsr	(Wait_VSync.skip).w
		addq.w	#1,(Level_frame_counter).w
		jsr	(Random_Number).w
		jsr	(Special_Events).w
		jsr	(Load_Objects).w
		jsr	(Process_Objects).w

		; check restart
		tst.b	(Restart_level_flag).w
		bne.w	LevelScreen
		jsr	(DeformBgLayer).w
		jsrb	Level_Events
		jsrb	Handle_Onscreen_Water_Height
		jsr	(Load_Rings).w
		jsr	(Animate_Palette).w
		jsr	(Animate_Tiles).w
		jsr	(Process_KosPlus_Module_Queue).w
		jsr	(OscillateNumDo).w
		jsr	(ChangeRingFrame).w
		jsr	(Render_Sprites).w
		bra.s	.loop
; ---------------------------------------------------------------------------

LevelExtraRender_Data:
		dc.w 2-1
		dc.l Render_HUD				; 0
		dc.l Render_Rings			; 1

; ---------------------------------------------------------------------------
; Spawn level main objects
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================

SpawnLevelMainSprites:
		move.l	#Obj_ResetCollisionResponseList,(Reserved_object_3+code_addr).w
		move.l	#Obj_Sonic,(Player_1+code_addr).w
		move.l	#Obj_DashDust,(Dust+code_addr).w
		move.l	#Obj_InstaShield,(Shield+code_addr).w
		rts
