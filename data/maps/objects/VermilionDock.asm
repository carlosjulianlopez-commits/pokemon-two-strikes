	object_const_def
	const_export VERMILIONDOCK_ROCKET1
	const_export VERMILIONDOCK_ROCKET2
	const_export VERMILIONDOCK_SAILOR

VermilionDock_Object:
	db $f ; border block

	def_warp_events
	warp_event 14,  0, LAST_MAP, 6
	warp_event 14,  2, SS_ANNE_1F, 2
	warp_event 14,  1, LAST_MAP, 6 ; llegada en barca desde Guyana

	def_bg_events
	bg_event 20,  0, TEXT_VERMILIONDOCK_TRUCK
	bg_event 21,  0, TEXT_VERMILIONDOCK_TRUCK

	def_object_events
	object_event 15,  1, SPRITE_ROCKET, STAY, LEFT, TEXT_VERMILIONDOCK_ROCKET1
	object_event 15,  0, SPRITE_ROCKET, STAY, LEFT, TEXT_VERMILIONDOCK_ROCKET2
	object_event 14,  2, SPRITE_SAILOR, STAY, UP, TEXT_VERMILIONDOCK_SAILOR

	def_warps_to VERMILION_DOCK
