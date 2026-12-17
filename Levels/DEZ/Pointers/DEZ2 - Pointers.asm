; ---------------------------------------------------------------------------
; DEZ2 level pointer data
; ---------------------------------------------------------------------------

		; Level init
		dc.l 0									; Resize
		dc.l 0									; Water resize
		dc.l 0									; After boss

		; Animate palette
		dc.l AnimatePalette_DoAniPal						; Animate palette main code
		dc.l AniPalette_DEZ							; Animate palette scripts

		; Animate tiles
		dc.l 0									; Animate art init
		dc.l AnimateTiles_DoAniPLC						; Animate tiles main code
		dc.l AniPLC_DEZ								; Animate tiles PLC scripts

		; Level setup
		dc.l DEZ1_ForegroundInit						; Foreground init
		dc.l DEZ1_ForegroundEvent						; Foreground event
		dc.l DEZ1_BackgroundInit						; Background init
		dc.l DEZ1_BackgroundEvent						; Background event

		; Art 1st 8x8 data, 2nd 8x8 data
		; Blocks pointer, 1st 16x16 data, 2nd 16x16 data
		; Chunks pointer, 1st 128x128 data, 2nd 128x128 data
		; Layout FG pointer, 1st data, 2nd data
		; Layout BG pointer, 1st data, 2nd data
		; Solid pointer, 1st data, 2nd data
		; Objects pointer, 1st data, 2nd data
		; Rings pointer, 1st data, 2nd data
		; Palette, Water palette, Music, Water flag (disabled by default)
		levartptrs \
		DEZ_8x8_KosPM, \
		0, \
		DEZ_16x16_Unc, \
		0, \
		0, \
		Chunk_table, \
		DEZ_128x128_KosP, \
		0, \
		Chunk_table+$800, \
		DEZ2_Layout_FG_KosP, \
		0, \
		DEZ_Layout_BG_Unc, \
		0, \
		0, \
		DEZ_Solid_Unc, \
		0, \
		0, \
		DEZ2_Objects_Unc, \
		0, \
		0, \
		DEZ2_Rings_Unc, \
		0, \
		0, \
		PalID_DEZ, \
		PalID_WaterDEZ, \
		mus_DEZ1

		; Floor
		dc.l AngleArray								; Angle map
		dc.l HeightMaps								; Height maps
		dc.l HeightMapsRot							; Height maps rotated

		; PLC
		dc.l PLC_DEZ2_Primary							; PLC1
		dc.l PLC_DEZ2_Secondary							; PLC2
		dc.l PLC_Animals_DEZ1							; PLC animals

		; Level size
		dc.w 0									; Level xstart
		dc.w $A20								; Level xend
		dc.w 0									; Level ystart
		dc.w $4A0								; Level yend

		; Starting water height
		dc.w $1000

		; Players palette
		dc.b PalID_Sonic
		dc.b PalID_Sonic							; Unused

		; Players water palette
		dc.b PalID_WaterSonic
		dc.b PalID_WaterSonic							; Unused

		; Players start location
		binclude "Levels/DEZ/Start Location/Sonic/Act 2.bin"
		binclude "Levels/DEZ/Start Location/Sonic/Act 2.bin"							; Unused

		; Debug Mode
	if (GameDebug)&&(~~GameDebugAlt)
		dc.l Debug_DEZ1								; Debug Mode
	else
		dc.l 0									; Unused
	endif
