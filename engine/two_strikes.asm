TwoStrikesStartingKit::
; equipo, mochila y marcas con las que empieza la partida
	ld hl, .rivalName
	ld de, wRivalName
	ld bc, 5
	call CopyData

	ld a, PSYDUCK
	ld [wCurPartySpecies], a
	ld a, 25
	ld [wCurEnemyLevel], a
	ld a, $10 ; equipo del jugador, sin pedir mote
	ld [wMonDataLocation], a
	call AddPartyMon
	xor a
	ld [wMonDataLocation], a
	ld a, PSYDUCK
	ld [wNamedObjectIndex], a
	call GetMonName
	ld hl, wNameBuffer
	ld de, wPartyMonNicks
	ld bc, NAME_LENGTH
	call CopyData
	ld hl, wPartyMon1Moves
	ld de, .psyduckMoves
	call .setMoves

	ld hl, .items
.itemLoop
	ld a, [hli]
	cp -1
	jr z, .itemsDone
	ld [wCurItem], a
	ld a, [hli]
	ld [wItemQuantity], a
	push hl
	ld hl, wNumBagItems
	call AddItemToInventory
	pop hl
	jr .itemLoop
.itemsDone
	SetEvent EVENT_GOT_STARTER
	SetEvent EVENT_GOT_POKEDEX
	SetEvent EVENT_GOT_TOWN_MAP
	ld a, VERMILION_CITY
	ld [wLastBlackoutMap], a
	ret

; copia 4 ataques (de) y sus PP al Pokémon cuyos ataques están en hl
.setMoves
	push hl
	ld b, NUM_MOVES
.moveLoop
	ld a, [de]
	inc de
	ld [hli], a
	dec b
	jr nz, .moveLoop
	pop hl
	ld bc, wPartyMon1PP - wPartyMon1Moves
	add hl, bc
	ld b, NUM_MOVES
.ppLoop
	ld a, [de]
	inc de
	ld [hli], a
	dec b
	jr nz, .ppLoop
	ret

.rivalName
	db "AZUL@"

.psyduckMoves
	db WATER_GUN, CONFUSION, SCRATCH, DISABLE
	db 25, 25, 35, 20

.items
	db POKE_BALL, 10
	db POTION, 5
	db TOWN_MAP, 1
	db -1

TwoStrikesScytherMoves::
; ataques del SCYTHER que entrega Inés (el último del equipo)
	ld a, [wAddedToParty]
	and a
	ret z
	ld a, [wPartyCount]
	dec a
	ld hl, wPartyMon1Moves
	ld bc, PARTYMON_STRUCT_LENGTH
	call AddNTimes
	ld de, .scytherMoves
	jp TwoStrikesStartingKit.setMoves

.scytherMoves
	db SLASH, QUICK_ATTACK, WING_ATTACK, LEER
	db 20, 30, 35, 30

TwoStrikesBoostEevee::
; El EEVEE de AZUL: aspecto normal, estadísticas y vida un 50 % más altas
	ld a, [wIsInBattle]
	cp 2 ; combate contra entrenador
	ret nz
	ld a, [wTrainerClass]
	cp RIVAL1
	jr z, .rival
	cp RIVAL2
	jr z, .rival
	cp RIVAL3
	ret nz
.rival
	ld a, [wEnemyMonSpecies2]
	cp EEVEE
	ret nz
	ld hl, wEnemyMonMaxHP
	ld b, NUM_STATS
.stat
	ld a, [hli]
	ld d, a
	ld a, [hld]
	ld e, a ; de = valor
	srl d
	rr e ; de = valor / 2
	inc hl
	ld a, [hl]
	add e
	ld [hld], a
	ld a, [hl]
	adc d
	ld [hli], a
	inc hl
	dec b
	jr nz, .stat
; si aún no le han hecho daño, empieza con la vida nueva entera
	ld hl, wEnemyMon1MaxHP
	ld a, [wWhichPokemon]
	ld bc, wEnemyMon2 - wEnemyMon1
	call AddNTimes
	ld a, [wEnemyMonHP]
	cp [hl]
	ret nz
	inc hl
	ld a, [wEnemyMonHP + 1]
	cp [hl]
	ret nz
	ld a, [wEnemyMonMaxHP]
	ld [wEnemyMonHP], a
	ld a, [wEnemyMonMaxHP + 1]
	ld [wEnemyMonHP + 1], a
	ret
