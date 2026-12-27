_SSAnneCaptainsRoomRubCaptainsBackText::
	text "CAPITÁN: ¡Puajj!"
	line "Me siento fatal."
	cont "Me he mareado..."

	para "¡<PLAYER> le dio"
	line "un masaje al"
	cont "CAPITÁN!"

	para "(Scratch)..."
	line "(Scratch)...@"
	text_end

_SSAnneCaptainsRoomCaptainIFeelMuchBetterText::
	text "CAPITÁN: ¡Uf!"
	line "¡Gracias! ¡Ya"
	cont "estoy mucho"
	cont "mejor!"

	para "¿Quieres ver mi"
	line "técnica CORTE?"

	para "Te la enseñaría si"
	line "no estuviera"
	cont "enfermo..."

	para "¡Ya sé! ¡Toma"
	line "esto!"

	para "¡Enséñasela a tu"
	line "#MON y podrás"
	cont "verla siempre!"
	prompt

_SSAnneCaptainsRoomCaptainReceivedHM01Text::
	text "¡<PLAYER> obtiene"
	line "@"
	text_ram wStringBuffer
	text "!@"
	text_end

_SSAnneCaptainsRoomCaptainNotSickAnymoreText::
	text "CAPITÁN: ¡Uf!"

	para "Ya no estoy"
	line "enfermo, así que"
	cont "habrá que zarpar."
	done

_SSAnneCaptainsRoomCaptainHM01NoRoomText::
	text "¡Oh no! ¡No"
	line "tienes sitio"
	cont "para esto!"
	done

_SSAnneCaptainsRoomTrashText::
	text "¡Puaj! ¡No debería"
	line "haber mirado!"
	done

_SSAnneCaptainsRoomSeasickBookText::
	text "Comó combatir el"
	line "Mareo..."
	cont "¡El CAPITÁN está"
	cont "leyendo esto!"
	done
