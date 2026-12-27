GuyanaCabin_Script:
	jp EnableAutoTextBoxDrawing

GuyanaCabin_TextPointers:
	def_text_pointers
	dw_const GuyanaCabinPCText,     TEXT_GUYANACABIN_PC
	dw_const GuyanaCabinRadioText,  TEXT_GUYANACABIN_RADIO
	dw_const GuyanaCabinLetterText, TEXT_GUYANACABIN_LETTER
	dw_const GuyanaCabinShelfText,  TEXT_GUYANACABIN_SHELF
	dw_const GuyanaCabinLeavesText, TEXT_GUYANACABIN_LEAVES

GuyanaCabinPCText:
	text_asm
	ld a, SFX_TURN_ON_PC
	call PlaySound
	ld hl, .Boot
	call PrintText
	ld hl, .Log1
	call PrintText
	ld hl, .Log2
	call PrintText
	ld hl, .Log3
	call PrintText
	ld hl, .Log4
	call PrintText
	ld hl, .Log5
	call PrintText
	ld hl, .Log6
	call PrintText
	CheckEvent EVENT_TS_PC_READ
	jr z, .first
	CheckEvent EVENT_TS_PC_READ_2
	jr z, .second
	ld hl, .Ghost
	call PrintText
	jr .end
.first
	SetEvent EVENT_TS_PC_READ
	jr .end
.second
	SetEvent EVENT_TS_PC_READ_2
.end
	ld hl, .End
	call PrintText
	jp TextScriptEnd

.Boot:
	text_far _TSPcBootText
	text_end

.Log1:
	text_far _TSPcLog1Text
	text_end

.Log2:
	text_far _TSPcLog2Text
	text_end

.Log3:
	text_far _TSPcLog3Text
	text_end

.Log4:
	text_far _TSPcLog4Text
	text_end

.Log5:
	text_far _TSPcLog5Text
	text_end

.Log6:
	text_far _TSPcLog6Text
	text_end

.Ghost:
	text_far _TSPcGhostText
	text_end

.End:
	text_far _TSPcEndText
	text_end

GuyanaCabinRadioText:
	text_far _TSRadioText
	text_end

GuyanaCabinLetterText:
	text_far _TSLetterText
	text_end

GuyanaCabinShelfText:
	text_far _TSShelfText
	text_end

GuyanaCabinLeavesText:
	text_far _TSLeavesText
	text_end
