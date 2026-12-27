DiglettsCave_Script:
	call EnableAutoTextBoxDrawing
	ld hl, DiglettsCaveDemoEndCoords
	call ArePlayerCoordsInArray
	ret nc
	ld a, TEXT_DIGLETTSCAVE_GUY
	ldh [hTextID], a
	call DisplayTextID
	; un paso atrás
	ld a, PAD_DOWN
	ld [wSimulatedJoypadStatesEnd], a
	ld a, 1
	ld [wSimulatedJoypadStatesIndex], a
	jp StartSimulatingJoypadStates

DiglettsCaveDemoEndCoords:
	dbmapcoord 4, 10
	dbmapcoord 5, 10
	db -1 ; end

DiglettsCave_TextPointers:
	def_text_pointers
	dw_const DiglettsCaveGuyText, TEXT_DIGLETTSCAVE_GUY

DiglettsCaveGuyText:
	text_asm
	CheckEvent EVENT_TS_DEMO_END_2
	jr nz, .secret
	CheckEvent EVENT_TS_DEMO_END
	jr nz, .again
	SetEvent EVENT_TS_DEMO_END
	ld hl, .Stop
	jr .print
.again
	SetEvent EVENT_TS_DEMO_END_2
	ld hl, .Again
	jr .print
.secret
	ResetEvent EVENT_TS_DEMO_END_2
	ld hl, .Secret
.print
	call PrintText
	jp TextScriptEnd

.Stop:
	text_far _TSDemoStopText
	text_end

.Again:
	text_far _TSDemoAgainText
	text_end

.Secret:
	text_far _TSDemoSecretText
	text_end
