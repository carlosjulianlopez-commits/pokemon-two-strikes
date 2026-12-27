	object_const_def
	const_export GUYANARIVER_BOATMAN
	const_export GUYANARIVER_GUIDE

GuyanaRiver_Object:
	db $f ; border block

	def_warp_events
	warp_event  3,  3, GUYANA_CABIN, 1

	def_bg_events
	bg_event  1, 15, TEXT_GUYANARIVER_CARVED_PALM
	bg_event  7,  3, TEXT_GUYANARIVER_PALM

	def_object_events
	object_event 13,  7, SPRITE_SAILOR, STAY, LEFT, TEXT_GUYANARIVER_BOATMAN
	object_event  6, 11, SPRITE_FISHING_GURU, STAY, NONE, TEXT_GUYANARIVER_GUIDE

	def_warps_to GUYANA_RIVER
