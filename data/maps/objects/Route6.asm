	object_const_def
	const_export ROUTE6_COOLTRAINER_M1
	const_export ROUTE6_COOLTRAINER_F1
	const_export ROUTE6_GUARD1
	const_export ROUTE6_GUARD2

Route6_Object:
	db $f ; border block

	def_warp_events
	warp_event  9,  1, ROUTE_6_GATE, 3
	warp_event 10,  1, ROUTE_6_GATE, 3
	warp_event 10,  7, ROUTE_6_GATE, 1
	warp_event 17, 13, UNDERGROUND_PATH_ROUTE_6, 1

	def_bg_events
	bg_event 19, 15, TEXT_ROUTE6_UNDERGROUND_PATH_SIGN

	def_object_events
	object_event 10, 29, SPRITE_COOLTRAINER_M, STAY, LEFT, TEXT_ROUTE6_COOLTRAINER_M1, OPP_JR_TRAINER_M, 11
	object_event 10, 20, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_ROUTE6_COOLTRAINER_F1, OPP_JR_TRAINER_F, 26
	object_event 10,  7, SPRITE_SUPER_NERD, STAY, DOWN, TEXT_ROUTE6_GUARD1
	object_event 17, 13, SPRITE_GAMBLER, STAY, DOWN, TEXT_ROUTE6_GUARD2

	def_warps_to ROUTE_6
