GuyanaRiver_Script:
	jp EnableAutoTextBoxDrawing

GuyanaRiver_TextPointers:
	def_text_pointers
	dw_const GuyanaRiverBoatmanText,    TEXT_GUYANARIVER_BOATMAN
	dw_const GuyanaRiverGuideText,      TEXT_GUYANARIVER_GUIDE
	dw_const GuyanaRiverCarvedPalmText, TEXT_GUYANARIVER_CARVED_PALM
	dw_const GuyanaRiverPalmText,       TEXT_GUYANARIVER_PALM

GuyanaRiverBoatmanText:
	text_asm
	ld hl, .Ask
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .no
	ld hl, .Yes
	call PrintText
	; zarpar: aparecer en el muelle de Carmín
	ld a, VERMILION_DOCK
	ldh [hWarpDestinationMap], a
	ld a, 2
	ld [wDestinationWarpID], a
	ld a, VERMILION_CITY
	ld [wLastMap], a
	ld hl, wStatusFlags3
	set BIT_WARP_FROM_CUR_SCRIPT, [hl]
	jp TextScriptEnd
.no
	ld hl, .No
	call PrintText
	jp TextScriptEnd

.Ask:
	text_far _TSBoatmanAskText
	text_end

.Yes:
	text_far _TSBoatmanYesText
	text_end

.No:
	text_far _TSBoatmanNoText
	text_end

GuyanaRiverGuideText:
	text_asm
	ld hl, wCurrentMapScriptFlags
	bit 0, [hl]
	set 0, [hl]
	ld hl, .First
	jr z, .print
	ld hl, .Second
.print
	call PrintText
	jp TextScriptEnd

.First:
	text_far _TSGuideText
	text_end

.Second:
	text_far _TSGuide2Text
	text_end

GuyanaRiverCarvedPalmText:
	text_asm
	ld hl, .Carve
	call PrintText
	ld a, MEW
	call PlayCry
	call WaitForSoundToFinish
	SetEvent EVENT_TS_FOUND_PALM
	jp TextScriptEnd

.Carve:
	text_far _TSPalmCarveText
	text_end

GuyanaRiverPalmText:
	text_far _TSPalmText
	text_end
