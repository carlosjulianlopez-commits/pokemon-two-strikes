GuyanaCabin_Object:
	db $a ; border block

	def_warp_events
	warp_event  2,  7, GUYANA_RIVER, 1
	warp_event  3,  7, GUYANA_RIVER, 1

	def_bg_events
	bg_event  0,  1, TEXT_GUYANACABIN_PC
	bg_event  2,  0, TEXT_GUYANACABIN_RADIO
	bg_event  3,  4, TEXT_GUYANACABIN_LETTER
	bg_event  4,  4, TEXT_GUYANACABIN_LETTER
	bg_event  7,  1, TEXT_GUYANACABIN_SHELF
	bg_event  7,  3, TEXT_GUYANACABIN_LEAVES

	def_object_events

	def_warps_to GUYANA_CABIN
