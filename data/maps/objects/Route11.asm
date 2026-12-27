	object_const_def
	const_export ROUTE11_GAMBLER1
	const_export ROUTE11_GAMBLER2
	const_export ROUTE11_YOUNGSTER1
	const_export ROUTE11_GUARD1
	const_export ROUTE11_GUARD2

Route11_Object:
	db $f ; border block

	def_warp_events
	warp_event 49,  8, ROUTE_11_GATE_1F, 1
	warp_event 49,  9, ROUTE_11_GATE_1F, 1
	warp_event 58,  8, ROUTE_11_GATE_1F, 3
	warp_event 58,  9, ROUTE_11_GATE_1F, 3
	warp_event  4,  5, DIGLETTS_CAVE_ROUTE_11, 1

	def_bg_events
	bg_event  1,  5, TEXT_ROUTE11_DIGLETTSCAVE_SIGN

	def_object_events
	object_event  6,  6, SPRITE_GAMBLER, STAY, DOWN, TEXT_ROUTE11_GAMBLER1, OPP_GAMBLER, 8
	object_event 22,  4, SPRITE_GAMBLER, STAY, DOWN, TEXT_ROUTE11_GAMBLER2, OPP_YOUNGSTER, 16
	object_event 13,  5, SPRITE_YOUNGSTER, STAY, LEFT, TEXT_ROUTE11_YOUNGSTER1, OPP_YOUNGSTER, 15
	object_event 49,  8, SPRITE_SAILOR, STAY, LEFT, TEXT_ROUTE11_GUARD1
	object_event 49,  9, SPRITE_SAILOR, STAY, LEFT, TEXT_ROUTE11_GUARD2

	def_warps_to ROUTE_11
