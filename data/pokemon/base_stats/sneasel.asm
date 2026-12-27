	db DEX_SNEASEL ; pokedex id

	db  55,  95,  55, 115,  55
	;   hp  atk  def  spd  spc

	db DARK, ICE ; type
	db 60 ; catch rate
	db 132 ; base exp

	INCBIN "gfx/pokemon/front/sneasel.pic", 0, 1 ; sprite dimensions
	dw SneaselPicFront, SneaselPicBack

	db SCRATCH, LEER, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm CUT, SURF, STRENGTH, TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, BLIZZARD, RAGE, DIG, MIMIC, DOUBLE_TEAM, BIDE, SWIFT, DREAM_EATER, REST, SUBSTITUTE
	; end

	db BANK(SneaselPicFront)
