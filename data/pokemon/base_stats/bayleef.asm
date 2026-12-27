	db DEX_BAYLEEF ; pokedex id

	db  60,  62,  80,  60,  72
	;   hp  atk  def  spd  spc

	db GRASS, GRASS ; type
	db 45 ; catch rate
	db 141 ; base exp

	INCBIN "gfx/pokemon/front/bayleef.pic", 0, 1 ; sprite dimensions
	dw BayleefPicFront, BayleefPicBack

	db TACKLE, GROWL, RAZOR_LEAF, REFLECT ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm CUT, STRENGTH, FLASH, TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, RAGE, SOLARBEAM, MIMIC, DOUBLE_TEAM, BIDE, REST, SUBSTITUTE
	; end

	db BANK(BayleefPicFront)
