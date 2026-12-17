; ===========================================================================
; Levels pointer data
; ===========================================================================

LevelLoadPointer:

		; DEZ
		include "Levels/DEZ/Pointers/DEZ1 - Pointers.asm"
		include "Levels/DEZ/Pointers/DEZ2 - Pointers.asm"
		include "Levels/DEZ/Pointers/DEZ3 - Pointers.asm"
		include "Levels/DEZ/Pointers/DEZ4 - Pointers.asm"

		zonewarning LevelLoadPointer,((Level_data_addr_RAM_end-Level_data_addr_RAM)*4)

; ===========================================================================
; Compressed level graphics - tile, primary patterns and block mappings
; ===========================================================================

;		Attribute	| Filename	| Folder

		; DEZ
		incfile.ba	DEZ_8x8_KosPM, "Levels/DEZ/Tiles/Primary.kospm"
		incfile.ba	DEZ_16x16_Unc, "Levels/DEZ/Blocks/Primary.unc"
		incfile.ba	DEZ_128x128_KosP, "Levels/DEZ/Chunks/Primary.kosp"

; ===========================================================================
; Collision data
; ===========================================================================

;		Attribute	| Filename	| Folder

		; Main
		incfile.ba	AngleArray, "Data/Misc/Floor/Angle Map.bin"
		incfile.ba	HeightMaps, "Data/Misc/Floor/Height Maps.bin"
		incfile.ba	HeightMapsRot, "Data/Misc/Floor/Height Maps Rotated.bin"

; ===========================================================================
; Level collision data
; ===========================================================================

;		Attribute	| Filename	| Folder

		; DEZ
		incfile.ba	DEZ_Solid_Unc, "Levels/DEZ/Collision/Primary.unc"

; ===========================================================================
; Level layout data
; ===========================================================================

;		Attribute	| Filename	| Folder

		; DEZ
		incfile.ba	DEZ1_Layout_FG_KosP, "Levels/DEZ/Layout/Act 1 Foreground.kosp"
		incfile.ba	DEZ2_Layout_FG_KosP, "Levels/DEZ/Layout/Act 2 Foreground.kosp"
		incfile.ba	DEZ3_Layout_FG_KosP, "Levels/DEZ/Layout/Act 3 Foreground.kosp"
		incfile.ba	DEZ4_Layout_FG_KosP, "Levels/DEZ/Layout/Act 4 Foreground.kosp"
		incfile.ba	DEZ_Layout_BG_Unc, "Levels/DEZ/Layout/Primary Background.unc"

; ===========================================================================
; Level objects data
; ===========================================================================

		; ObjectTerminat
		ObjectLayoutBoundary

;		Attribute	| Filename	| Folder

		; DEZ
		incfile.boa	DEZ1_Objects_Unc, "Levels/DEZ/Object Pos/Act 1.unc"
		incfile.boa	DEZ2_Objects_Unc, "Levels/DEZ/Object Pos/Act 2.unc"
		incfile.boa	DEZ3_Objects_Unc, "Levels/DEZ/Object Pos/Act 3.unc"
		incfile.boa	DEZ4_Objects_Unc, "Levels/DEZ/Object Pos/Act 4.unc"

; ===========================================================================
; Level rings data
; ===========================================================================

		; RingTerminat
		RingLayoutBoundary

;		Attribute	| Filename	| Folder

		; DEZ
		incfile.bra	DEZ1_Rings_Unc, "Levels/DEZ/Ring Pos/Act 1.unc"
		incfile.bra	DEZ2_Rings_Unc, "Levels/DEZ/Ring Pos/Act 2.unc"
		incfile.bra	DEZ3_Rings_Unc, "Levels/DEZ/Ring Pos/Act 3.unc"
		incfile.bra	DEZ4_Rings_Unc, "Levels/DEZ/Ring Pos/Act 4.unc"
