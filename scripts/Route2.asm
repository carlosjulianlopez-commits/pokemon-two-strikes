Route2_Script:
	jp EnableAutoTextBoxDrawing

Route2_TextPointers:
	def_text_pointers
	dw_const PickUpItemText,             TEXT_ROUTE2_MOON_STONE
	dw_const PickUpItemText,             TEXT_ROUTE2_HP_UP
	dw_const Route2Roadworks1Text,       TEXT_ROUTE2_ROADWORKS1
	dw_const Route2Roadworks2Text,       TEXT_ROUTE2_ROADWORKS2
	dw_const Route2Roadworks1Text,       TEXT_ROUTE2_ROADWORKS3
	dw_const Route2SignText,             TEXT_ROUTE2_SIGN
	dw_const Route2DiglettsCaveSignText, TEXT_ROUTE2_DIGLETTS_CAVE_SIGN

Route2SignText:
	text_far _Route2SignText
	text_end

Route2DiglettsCaveSignText:
	text_far _Route2DiglettsCaveSignText
	text_end

Route2Roadworks1Text:
	text_far _TSRoad1Text
	text_end

Route2Roadworks2Text:
	text_far _TSRoad2Text
	text_end
