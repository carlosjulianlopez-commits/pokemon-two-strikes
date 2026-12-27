	db DEX_ESPEON ; pokedex id

	db  65,  65,  60, 110, 113
	;   hp  atk  def  spd  spc

	db PSYCHIC_TYPE, PSYCHIC_TYPE ; type
	db 45 ; catch rate
	db 197 ; base exp

	INCBIN "gfx/pokemon/front/espeon.pic", 0, 1 ; sprite dimensions
	dw EspeonPicFront, EspeonPicBack

	db TACKLE, TAIL_WHIP, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm CUT, FLASH, TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, HYPER_BEAM, RAGE, PSYCHIC_M, MIMIC, DOUBLE_TEAM, BIDE, SWIFT, DREAM_EATER, REST, SUBSTITUTE
	; end

	db BANK(EspeonPicFront)
