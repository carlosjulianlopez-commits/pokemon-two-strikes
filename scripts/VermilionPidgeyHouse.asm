VermilionPidgeyHouse_Script:
	jp EnableAutoTextBoxDrawing

VermilionPidgeyHouse_TextPointers:
	def_text_pointers
	dw_const VermilionPidgeyHouseInesText,      TEXT_VERMILIONPIDGEYHOUSE_INES
	dw_const VermilionPidgeyHouseEliaText,      TEXT_VERMILIONPIDGEYHOUSE_ELIA
	dw_const VermilionPidgeyHouseGrowlitheText, TEXT_VERMILIONPIDGEYHOUSE_GROWLITHE
	dw_const VermilionPidgeyHouseLedgerText,    TEXT_VERMILIONPIDGEYHOUSE_LEDGER
	dw_const VermilionPidgeyHouseCratesText,    TEXT_VERMILIONPIDGEYHOUSE_CRATES

VermilionPidgeyHouseInesText:
	text_asm
	CheckEvent EVENT_TS_GOT_SCYTHER
	jr nz, .after
	ld a, [wPartyCount]
	cp PARTY_LENGTH
	jr nc, .noRoom
	ld hl, .Meet
	call PrintText
	ld hl, .Give
	call PrintText
	lb bc, SCYTHER, 25
	call GivePokemon
	jr nc, .noRoom
	SetEvent EVENT_TS_GOT_SCYTHER
	callfar TwoStrikesScytherMoves
	jr .done
.after
	ld hl, .After
	jr .print
.noRoom
	ld hl, .NoRoom
.print
	call PrintText
.done
	jp TextScriptEnd

.Meet:
	text_far _TSInesMeetText
	text_end

.Give:
	text_far _TSInesGiveText
	text_end

.After:
	text_far _TSInesAfterText
	text_end

.NoRoom:
	text_far _TSInesNoRoomText
	text_end

VermilionPidgeyHouseEliaText:
	text_far _TSEliaText
	text_end

VermilionPidgeyHouseGrowlitheText:
	text_asm
	ld hl, .Text
	call PrintText
	ld a, GROWLITHE
	call PlayCry
	call WaitForSoundToFinish
	jp TextScriptEnd

.Text:
	text_far _TSGrowlitheText
	text_end

VermilionPidgeyHouseLedgerText:
	text_far _TSLedgerText
	text_end

VermilionPidgeyHouseCratesText:
	text_far _TSCrateText
	text_end
