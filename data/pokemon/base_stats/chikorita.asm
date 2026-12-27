	db DEX_CHIKORITA ; pokedex id

	db  45,  49,  65,  45,  57
	;   hp  atk  def  spd  spc

	db GRASS, GRASS ; type
	db 45 ; catch rate
	db 64 ; base exp

	INCBIN "gfx/pokemon/front/chikorita.pic", 0, 1 ; sprite dimensions
	dw ChikoritaPicFront, ChikoritaPicBack

	db TACKLE, GROWL, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm CUT, FLASH, TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, RAGE, SOLARBEAM, MIMIC, DOUBLE_TEAM, BIDE, REST, SUBSTITUTE
	; end

	db BANK(ChikoritaPicFront)
