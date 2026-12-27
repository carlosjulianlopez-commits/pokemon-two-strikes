SECTION "Johto Test", ROMX

; versión de pruebas: en la Ruta 1 los 27 Pokémon nuevos salen en orden
JohtoTestEncounter:
	ld a, [wCurMap]
	cp ROUTE_1
	ret nz
	ld a, [wJohtoTestIndex]
	ld c, a
	ld b, 0
	ld hl, JohtoTestList
	add hl, bc
	ld a, [hl]
	ld [wCurPartySpecies], a
	ld [wEnemyMonSpecies2], a
	ld a, 10
	ld [wCurEnemyLevel], a
	ld a, c
	inc a
	cp JohtoTestList.end - JohtoTestList
	jr c, .store
	xor a
.store
	ld [wJohtoTestIndex], a
	ret

JohtoTestList:
	db CHIKORITA
	db BAYLEEF
	db MEGANIUM
	db CYNDAQUIL
	db QUILAVA
	db TYPHLOSION
	db TOTODILE
	db CROCONAW
	db FERALIGATR
	db CROBAT
	db MARILL
	db AZUMARILL
	db SUDOWOODO
	db AIPOM
	db ESPEON
	db UMBREON
	db SLOWKING
	db STEELIX
	db SCIZOR
	db HERACROSS
	db SNEASEL
	db DELIBIRD
	db HOUNDOUR
	db HOUNDOOM
	db KINGDRA
	db PHANPY
	db DONPHAN
.end