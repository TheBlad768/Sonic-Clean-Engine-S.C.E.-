; ---------------------------------------------------------------
; Debug
; ---------------------------------------------------------------

; =============== S U B R O U T I N E =======================================

SetUp_ObjAttributesSlotted_RaiseError:

		; check
		cmpa.w	#Slotted_object_bits_end,a2
		blo.s	.return

		; debug
		RaiseError "Slotted object buffer overflow", .return(pc)

.return
		rts
