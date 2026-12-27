	db DEX_HOUNDOOM ; pokedex id

	db  75,  90,  50,  95,  95
	;   hp  atk  def  spd  spc

	db DARK, FIRE ; type
	db 45 ; catch rate
	db 204 ; base exp

	INCBIN "gfx/pokemon/front/houndoom.pic", 0, 1 ; sprite dimensions
	dw HoundoomPicFront, HoundoomPicBack

	db LEER, EMBER, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_SLOW ; growth rate

	; tm/hm learnset
	tmhm STRENGTH, TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, HYPER_BEAM, RAGE, SOLARBEAM, MIMIC, DOUBLE_TEAM, BIDE, FIRE_BLAST, SWIFT, DREAM_EATER, REST, SUBSTITUTE
	; end

	db BANK(HoundoomPicFront)
