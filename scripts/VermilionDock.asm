VermilionDock_Script:
	call EnableAutoTextBoxDrawing
	ld hl, VermilionDock_ScriptPointers
	ld a, [wVermilionDockCurScript]
	jp CallFunctionInTable

VermilionDock_ScriptPointers:
	def_script_pointers
	dw_const VermilionDockDefaultScript,  SCRIPT_VERMILIONDOCK_DEFAULT
	dw_const VermilionDockAfter1Script,   SCRIPT_VERMILIONDOCK_AFTER_1
	dw_const VermilionDockAfter2Script,   SCRIPT_VERMILIONDOCK_AFTER_2

VermilionDockDefaultScript:
	CheckEvent EVENT_TS_BEAT_DOCK_ROCKET_2
	ret nz
	ld a, [wYCoord]
	cp 1
	ret nz
	ld a, [wXCoord]
	cp 14
	ret nz
	call Delay3
	CheckEvent EVENT_TS_BEAT_DOCK_ROCKET_1
	jr nz, VermilionDockStartSecondBattle
	ld a, TEXT_VERMILIONDOCK_ROCKET1
	ldh [hTextID], a
	call DisplayTextID
	ld hl, VermilionDockRocket1LoseText
	ld b, 50 ; equipo del primer recluta
	ld c, SCRIPT_VERMILIONDOCK_AFTER_1
	jr VermilionDockStartBattle

VermilionDockStartSecondBattle:
	ld a, TEXT_VERMILIONDOCK_ROCKET2
	ldh [hTextID], a
	call DisplayTextID
	ld hl, VermilionDockRocket2LoseText
	ld b, 51
	ld c, SCRIPT_VERMILIONDOCK_AFTER_2

VermilionDockStartBattle:
; hl = texto de derrota, b = número de equipo, c = siguiente paso
	push bc
	ld d, h
	ld e, l
	push hl
	ld hl, wStatusFlags3
	set BIT_TALKED_TO_TRAINER, [hl]
	set BIT_PRINT_END_BATTLE_TEXT, [hl]
	pop hl
	call SaveEndBattleTextPointers
	pop bc
	ld a, OPP_ROCKET
	ld [wCurOpponent], a
	ld a, b
	ld [wTrainerNo], a
	ld a, c
	ld [wVermilionDockCurScript], a
	xor a
	ldh [hJoyHeld], a
	ret

VermilionDockAfter1Script:
	ld a, [wIsInBattle]
	cp LOST_BATTLE
	jr z, VermilionDockResetScript
	SetEvent EVENT_TS_BEAT_DOCK_ROCKET_1
	jr VermilionDockStartSecondBattle

VermilionDockAfter2Script:
	ld a, [wIsInBattle]
	cp LOST_BATTLE
	jr z, VermilionDockResetScript
	SetEvent EVENT_TS_BEAT_DOCK_ROCKET_2
	ld a, TEXT_VERMILIONDOCK_LEAVE
	ldh [hTextID], a
	call DisplayTextID
	ld a, TOGGLE_DOCK_ROCKET_1
	ld [wToggleableObjectIndex], a
	predef HideObject
	ld a, TOGGLE_DOCK_ROCKET_2
	ld [wToggleableObjectIndex], a
	predef HideObject

VermilionDockResetScript:
	xor a ; SCRIPT_VERMILIONDOCK_DEFAULT
	ld [wJoyIgnore], a
	ld [wVermilionDockCurScript], a
	ret

VermilionDock_TextPointers:
	def_text_pointers
	dw_const VermilionDockRocket1Text, TEXT_VERMILIONDOCK_ROCKET1
	dw_const VermilionDockRocket2Text, TEXT_VERMILIONDOCK_ROCKET2
	dw_const VermilionDockSailorText,  TEXT_VERMILIONDOCK_SAILOR
	dw_const VermilionDockTruckText,   TEXT_VERMILIONDOCK_TRUCK
	dw_const VermilionDockLeaveText,   TEXT_VERMILIONDOCK_LEAVE

VermilionDockRocket1Text:
	text_far _TSRocket1Text
	text_end

VermilionDockRocket2Text:
	text_far _TSRocket2Text
	text_end

VermilionDockRocket1LoseText:
	text_far _TSRocket1LoseText
	text_end

VermilionDockRocket2LoseText:
	text_far _TSRocket2LoseText
	text_end

VermilionDockSailorText:
	text_far _TSDockSailorText
	text_end

VermilionDockLeaveText:
	text_far _TSRocketsLeaveText
	text_end

VermilionDockTruckText:
	text_asm
	ld hl, .Truck
	call PrintText
	ld hl, .Tail
	call PrintText
	ld a, MEW
	call PlayCry
	call WaitForSoundToFinish
	jp TextScriptEnd

.Truck:
	text_far _TSTruckText
	text_end

.Tail:
	text_far _TSTruckTailText
	text_end
