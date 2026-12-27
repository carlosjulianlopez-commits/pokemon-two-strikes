Route4_Script:
	call EnableAutoTextBoxDrawing
	call Route4DemoEndCheck
	ld hl, Route4TrainerHeaders
	ld de, Route4_ScriptPointers
	ld a, [wRoute4CurScript]
	call ExecuteCurMapScriptInTable
	ld [wRoute4CurScript], a
	ret

Route4_ScriptPointers:
	def_script_pointers
	dw_const CheckFightingMapTrainers,              SCRIPT_ROUTE4_DEFAULT
	dw_const DisplayEnemyTrainerTextAndStartBattle, SCRIPT_ROUTE4_START_BATTLE
	dw_const EndTrainerBattle,                      SCRIPT_ROUTE4_END_BATTLE

Route4_TextPointers:
	def_text_pointers
	dw_const Route4CooltrainerF1Text, TEXT_ROUTE4_COOLTRAINER_F1
	dw_const Route4CooltrainerF2Text, TEXT_ROUTE4_COOLTRAINER_F2
	dw_const PickUpItemText,          TEXT_ROUTE4_TM_WHIRLWIND
	dw_const Route4DemoGuyText,       TEXT_ROUTE4_DEMO_GUY
	dw_const PokeCenterSignText,      TEXT_ROUTE4_POKECENTER_SIGN
	dw_const Route4MtMoonSignText,    TEXT_ROUTE4_MT_MOON_SIGN
	dw_const Route4SignText,          TEXT_ROUTE4_SIGN

Route4TrainerHeaders:
	def_trainers 2
Route4TrainerHeader0:
	trainer EVENT_BEAT_ROUTE_4_TRAINER_0, 3, Route4CooltrainerF2BattleText, Route4CooltrainerF2EndBattleText, Route4CooltrainerF2AfterBattleText
	db -1 ; end

Route4CooltrainerF1Text:
	text_far _Route4CooltrainerF1Text
	text_end

Route4CooltrainerF2Text:
	text_asm
	ld hl, Route4TrainerHeader0
	call TalkToTrainer
	jp TextScriptEnd

Route4CooltrainerF2BattleText:
	text_far _Route4CooltrainerF2BattleText
	text_end

Route4CooltrainerF2EndBattleText:
	text_far _Route4CooltrainerF2EndBattleText
	text_end

Route4CooltrainerF2AfterBattleText:
	text_far _Route4CooltrainerF2AfterBattleText
	text_end

Route4MtMoonSignText:
	text_far _Route4MtMoonSignText
	text_end

Route4SignText:
	text_far _Route4SignText
	text_end

Route4DemoEndCheck:
	CheckEvent EVENT_TS_DEMO_SEEN
	ret nz
	ld a, [wYCoord]
	cp 7
	ret nz
	ld a, [wXCoord]
	cp 18
	ret nz
	SetEvent EVENT_TS_DEMO_SEEN
	ld a, TEXT_ROUTE4_DEMO_GUY
	ldh [hTextID], a
	jp DisplayTextID

Route4DemoGuyText:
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
