Route11_Script:
	call EnableAutoTextBoxDrawing
	ld hl, Route11TrainerHeaders
	ld de, Route11_ScriptPointers
	ld a, [wRoute11CurScript]
	call ExecuteCurMapScriptInTable
	ld [wRoute11CurScript], a
	ret

Route11_ScriptPointers:
	def_script_pointers
	dw_const CheckFightingMapTrainers,              SCRIPT_ROUTE11_DEFAULT
	dw_const DisplayEnemyTrainerTextAndStartBattle, SCRIPT_ROUTE11_START_BATTLE
	dw_const EndTrainerBattle,                      SCRIPT_ROUTE11_END_BATTLE

Route11_TextPointers:
	def_text_pointers
	dw_const Route11Gambler1Text, TEXT_ROUTE11_GAMBLER1
	dw_const Route11Gambler2Text, TEXT_ROUTE11_GAMBLER2
	dw_const Route11Youngster1Text, TEXT_ROUTE11_YOUNGSTER1
	dw_const Route11Guard1Text, TEXT_ROUTE11_GUARD1
	dw_const Route11Guard2Text, TEXT_ROUTE11_GUARD2
	dw_const Route11DiglettsCaveSignText, TEXT_ROUTE11_DIGLETTSCAVE_SIGN

Route11TrainerHeaders:
	def_trainers
Route11TrainerHeader0:
	trainer EVENT_BEAT_ROUTE_11_TRAINER_0, 3, Route11Gambler1BattleText, Route11Gambler1EndBattleText, Route11Gambler1AfterBattleText
Route11TrainerHeader1:
	trainer EVENT_BEAT_ROUTE_11_TRAINER_1, 2, Route11Gambler2BattleText, Route11Gambler2EndBattleText, Route11Gambler2AfterBattleText
Route11TrainerHeader2:
	trainer EVENT_BEAT_ROUTE_11_TRAINER_2, 3, Route11Youngster1BattleText, Route11Youngster1EndBattleText, Route11Youngster1AfterBattleText
	db -1 ; end

Route11Gambler1Text:
	text_asm
	ld hl, Route11TrainerHeader0
	call TalkToTrainer
	jp TextScriptEnd

Route11Gambler1BattleText:
	text_far _Route11Gambler1BattleText
	text_end

Route11Gambler1EndBattleText:
	text_far _Route11Gambler1EndBattleText
	text_end

Route11Gambler1AfterBattleText:
	text_far _Route11Gambler1AfterBattleText
	text_end

Route11Gambler2Text:
	text_asm
	ld hl, Route11TrainerHeader1
	call TalkToTrainer
	jp TextScriptEnd

Route11Gambler2BattleText:
	text_far _Route11Gambler2BattleText
	text_end

Route11Gambler2EndBattleText:
	text_far _Route11Gambler2EndBattleText
	text_end

Route11Gambler2AfterBattleText:
	text_far _Route11Gambler2AfterBattleText
	text_end

Route11Youngster1Text:
	text_asm
	ld hl, Route11TrainerHeader2
	call TalkToTrainer
	jp TextScriptEnd

Route11Youngster1BattleText:
	text_far _Route11Youngster1BattleText
	text_end

Route11Youngster1EndBattleText:
	text_far _Route11Youngster1EndBattleText
	text_end

Route11Youngster1AfterBattleText:
	text_far _Route11Youngster1AfterBattleText
	text_end

Route11DiglettsCaveSignText:
	text_far _Route11DiglettsCaveSignText
	text_end

Route11Guard1Text:
	text_far _TSGuard3Text
	text_end

Route11Guard2Text:
	text_far _TSGuard4Text
	text_end
