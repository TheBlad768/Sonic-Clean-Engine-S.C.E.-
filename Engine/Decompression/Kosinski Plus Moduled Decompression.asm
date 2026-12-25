; ---------------------------------------------------------------------------
; Adds Kosinski Plus-compressed data to the decompression queue
;
; Inputs:
; a1 = compressed data address
; a2 = decompression destination in RAM
; See https://segaretro.org/Kosinski_compression for format description
; Optimized by Flamewing
; See https://github.com/flamewing/mdcomp
; ---------------------------------------------------------------------------
; Permission to use, copy, modify, and/or distribute this software for any
; purpose with or without fee is hereby granted.
;
; THE SOFTWARE IS PROVIDED "AS IS" AND THE AUTHOR DISCLAIMS ALL WARRANTIES
; WITH REGARD TO THIS SOFTWARE INCLUDING ALL IMPLIED WARRANTIES OF
; MERCHANTABILITY AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR
; ANY SPECIAL, DIRECT, INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES
; WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN AN
; ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT
; OF OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================

Queue_KosPlus:
		move.w	(KosPlus_decomp_queue_count).w,d0
		addq.w	#1,(KosPlus_decomp_queue_count).w
		lsl.w	#3,d0								; multiply by 8
		lea	(KosPlus_decomp_queue).w,a3
		adda.w	d0,a3

	if DEBUG_KosinskiPlus
		; RaiseError is only available in DEBUG builds
		ifdebug	jsr	(Queue_KosPlus_RaiseError).l				; raise an error if there is kosinski plus buffer overflow
	endif

		move.l	a1,(a3)+							; store source
		move.l	a2,(a3)+							; store destination
		rts

; ---------------------------------------------------------------------------
; Adds pattern load requests to the Kosinski Plus decompression queue
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================

LoadPLC_Raw_KosPlus:
		move.w	(a5)+,d6
		bmi.s	.Done								; branch, if no queue in list

.queuePieces
		movea.l	(a5)+,a1							; store source address
		movea.l	(a5)+,a2							; store destination RAM address
		bsr.s	Queue_KosPlus
		dbf	d6,.queuePieces

.Done
		rts

; ---------------------------------------------------------------------------
; Processes the first module on the queue
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================

Process_KosPlus_Module_Queue:

		; check
		tst.w	(KosPlus_modules_left).w
		beq.s	.Done
		bmi.s	.DecompressionStarted

		; set
		movea.l	(KosPlus_module_queue).w,a1
		lea	(KosPlus_decomp_buffer).w,a2
		bsr.s	Queue_KosPlus							; add current module to decompression queue
		ori.w	#bit2mask16(15),(KosPlus_modules_left).w			; and set bit to signify decompression in progress

.Done
		rts
; ---------------------------------------------------------------------------

.DecompressionStarted
		tst.w	(KosPlus_decomp_queue_count).w
		bne.s	.Done								; branch if the decompression isn't complete

		; otherwise, DMA the decompressed data to VRAM
		andi.w	#~bit2mask16(15),(KosPlus_modules_left).w
		move.w	#$1000/2,d3							; set size of art
		subq.w	#1,(KosPlus_modules_left).w
		bne.s	.Skip								; branch if it isn't the last module
		move.w	(KosPlus_last_module_size).w,d3					; set size of art

.Skip
		move.w	(KosPlus_module_destination).w,d2				; load art destination
		move.w	d2,d0
		add.w	d3,d0
		add.w	d3,d0
		move.w	d0,(KosPlus_module_destination).w				; set new destination
		move.l	(KosPlus_decomp_source).w,(KosPlus_module_source).w		; set new source
		move.l	#dmaSource(KosPlus_decomp_buffer),d1				; set art data

		; load art to VRAM
		disableIntsSave
		bsr.w	Add_To_DMA_Queue
		enableIntsSave

		; check
		tst.w	(KosPlus_modules_left).w
		bne.s	.Done								; return if this wasn't the last module
		lea	(KosPlus_module_queue).w,a0
		lea	6(a0),a1

	rept bytesToXcnt(KosPlus_module_queue_end-KosPlus_module_queue,8)
		move.l	(a1)+,(a0)+							; otherwise, shift all entries up
		move.l	(a1)+,(a0)+
	endr

	if bytesToXcnt(KosPlus_module_queue_end-KosPlus_module_queue,8)&2
		move.w	(a1)+,(a0)+
	endif

		; clear last slot
		moveq	#0,d0
		move.l	d0,(a0)+							; and mark the last slot as free
		move.w	d0,(a0)+

		; check
		move.l	(KosPlus_module_queue).w,d0
		beq.s	LoadPLC_Raw_KosPlusM.Done					; return if the queue is now empty
		movea.l	d0,a1
		move.w	(KosPlus_module_destination).w,d2
		bra.s	Process_KosPlus_Module_Queue_Init

; ---------------------------------------------------------------------------
; Adds pattern load requests to the Kosinski Plus Moduled decompression queue
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================

LoadPLC_Raw_KosPlusM:
		move.w	(a5)+,d6
		bmi.s	.Done								; branch, if no queue in list

.queuePieces
		movea.l	(a5)+,a1							; store source address
		move.w	(a5)+,d2							; store destination VRAM address
		bsr.s	Queue_KosPlus_Module
		dbf	d6,.queuePieces

.Done
		rts

; ---------------------------------------------------------------------------
; Adds a Kosinski Plus Moduled archive to the module queue
;
; Inputs:
; a1 = address of the archive
; d2 = destination in VRAM
; See https://segaretro.org/Kosinski_compression#Kosinski_Moduled_compression for format description
; Optimized by Flamewing
; See https://github.com/flamewing/mdcomp
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================

Queue_KosPlus_Module:
		lea	(KosPlus_module_queue).w,a2
		tst.l	(a2)								; is the first slot free?
		beq.s	Process_KosPlus_Module_Queue_Init				; if it is, branch

.findFreeSlot
		addq.w	#6,a2								; otherwise, check next slot
		tst.l	(a2)
		bne.s	.findFreeSlot

	if DEBUG_KosinskiPlusModule
		; RaiseError is only available in DEBUG builds
		ifdebug	jsr	(Queue_KosPlus_Module_RaiseError).l			; raise an error if there is kosinski plus moduled buffer overflow
	endif

		move.l	a1,(a2)+							; store source address
		move.w	d2,(a2)+							; store destination VRAM address
		rts

; ---------------------------------------------------------------------------
; Initializes processing of the first module on the queue
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================

Process_KosPlus_Module_Queue_Init:
		move.w	(a1)+,d3							; get uncompressed size
		move.w	d3,d0
		lsr.w	d3								; division by 2
		rol.w	#4,d0
		andi.w	#$1F,d0								; get number of complete modules
		move.w	d0,(KosPlus_modules_left).w
		andi.w	#$7FF,d3							; get size of last module in words
		bne.s	.Gotleftover							; branch if it's non-zero
		subq.w	#1,(KosPlus_modules_left).w					; otherwise decrement the number of modules
		move.w	#$1000/2,d3							; and take the size of the last module to be $800 words

.Gotleftover
		move.w	d3,(KosPlus_last_module_size).w
		move.w	d2,(KosPlus_module_destination).w
		move.l	a1,(KosPlus_module_source).w
		addq.w	#1,(KosPlus_modules_left).w					; store total number of modules
		rts

; ---------------------------------------------------------------------------
; Checks if V-int occured in the middle of Kosinski Plus queue processing
; and stores the location from which processing is to resume if it did
; ---------------------------------------------------------------------------

; $00(sp) = return address to V-int (4 bytes)
; $04(sp) = saved all the registers to the stack (d0-a6, 60 bytes)
; $40(sp) = interrupted sr (2 bytes)
; $42(sp) = interrupted pc (4 bytes)

VInt_KosPlus_Bookmark	= $42

; =============== S U B R O U T I N E =======================================

Set_KosPlus_Bookmark:
		tst.w	(KosPlus_decomp_queue_count).w
		bpl.s	.Done								; branch if a decompression wasn't in progress
		move.l	VInt_KosPlus_Bookmark(sp),d0					; check address V-int is supposed to rte/rtr to
		cmpi.l	#Process_KosPlus_Queue.Main,d0
		blo.s	.Done
		cmpi.l	#Process_KosPlus_Queue.Done,d0
		bhs.s	.Done
		move.l	d0,(KosPlus_decomp_bookmark).w
		move.l	#Backup_KosPlus_Registers,VInt_KosPlus_Bookmark(sp)		; force V-int to rte/rtr here instead if needed

.Done
		rts

; ---------------------------------------------------------------------------
; Processes the first entry in the Kosinski Plus decompression queue
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================

Process_KosPlus_Queue:
		tst.w	(KosPlus_decomp_queue_count).w
		beq.s	Set_KosPlus_Bookmark.Done
		bpl.s	.Main								; branch if a decompression was not interrupted by V-int

		; V-int
		movem.w	(KosPlus_decomp_stored_registers).w,d0/d2/d4-d7
		movem.l	(KosPlus_decomp_stored_registers+(2*6)).w,a0-a1/a5
		move.l	(KosPlus_decomp_bookmark).w,-(sp)
		move.w	(KosPlus_decomp_stored_SR).w,-(sp)
		rtr									; restore ccr
; ---------------------------------------------------------------------------

.Main
		ori.w	#bit2mask16(15),(KosPlus_decomp_queue_count).w			; set sign bit to signify decompression in progress
		movem.l	(KosPlus_decomp_source).w,a0-a1					; load source and destination
		include "Engine/Decompression/Kosinski Plus Internal.asm"
		movem.l	a0-a1,(KosPlus_decomp_source).w					; set source and destination
		andi.w	#~bit2mask16(15),(KosPlus_decomp_queue_count).w			; clear decompression in progress bit

		; check
		subq.w	#1,(KosPlus_decomp_queue_count).w
		beq.s	.Done								; branch if there aren't any entries remaining in the queue
		lea	(KosPlus_decomp_queue).w,a0
		lea	8(a0),a1

	rept bytesToXcnt(KosPlus_decomp_queue_end-KosPlus_decomp_queue,8)
		move.l	(a1)+,(a0)+							; otherwise, shift all entries up
		move.l	(a1)+,(a0)+
	endr

.Done
		rts
; ---------------------------------------------------------------------------

Backup_KosPlus_Registers:
		move.w	sr,(KosPlus_decomp_stored_SR).w
		movem.w	d0/d2/d4-d7,(KosPlus_decomp_stored_registers).w
		movem.l	a0-a1/a5,(KosPlus_decomp_stored_registers+(2*6)).w
		rts

; ---------------------------------------------------------------------------
; Clears the Kosinski Plus Moduled decompression queue and its associated variables
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================

Clear_KosPlus_Module_Queue:
		clearRAM KosPlus_decomp_queue_count, KosPlus_module_queue_end		; clear the KosPlusM bytes
		rts
