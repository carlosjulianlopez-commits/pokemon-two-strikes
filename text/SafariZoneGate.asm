_SafariZoneGateSafariZoneWorker1Text::
	text "¡Bienvenido a la"
	line "ZONA del SAFARI!"
	done

_SafariZoneGateSafariZoneWorker1LeavingEarlyText::
	text "¿Ya te vas?@"
	text_end

_SafariZoneGateSafariZoneWorker1ReturnSafariBallsText::
	text "Devuelve las"
	line "SAFARI BALL que"
	cont "te sobren."
	done

_SafariZoneGateSafariZoneWorker1GoodLuckText::
	text "¡Buena suerte!"
	done

_SafariZoneGateSafariZoneWorker1GoodHaulComeAgainText::
	text "¿Has tenido buena"
	line "caza? ¡Vuelve"
	cont "cuando quieras!"
	done

_SafariZoneGateSafariZoneWorker1WouldYouLikeToJoinText::
	text "¡Por sólo 500¥,"
	line "podrás atrapar a"
	cont "todos los #MON"
	cont "que quieras en"
	cont "el parque!"

	para "¿Te gustaría"
	line "unirte a la caza?@"
	text_end

_SafariZoneGateSafariZoneWorker1ThatllBe500PleaseText::
	text "Serán @"
	text_bcd wPriceTemp, $c3
	text "¥."
	line "¡Gracias!"

	para "Aquí solo se usa"
	line "una # BALL"
	cont "especial."

	para "¡<PLAYER> recibe"
	line "30 SAFARI BALLs!@"
	text_end

_SafariZoneGateSafariZoneWorker1CallYouOnThePAText::
	text_start

	para "¡Te avisaremos"
	line "cuando se agoten"
	cont "tus SAFARI BALL"
	cont "o tu tiempo!"
	done

_SafariZoneGateSafariZoneWorker1PleaseComeAgainText::
	text "¡Bien! ¡Vuelve"
	line "cuando quieras!"
	done

_SafariZoneGateSafariZoneWorker1NotEnoughMoneyText::
	text "¡Uuups! ¡No hay"
	line "bastante dinero!"
	done

_SafariZoneGateSafariZoneWorker2FirstTimeHereText::
	text "¡Hola! ¿Es tu"
	line "primera vez aquí?"
	done

_SafariZoneGateSafariZoneWorker2SafariZoneExplanationText::
	text "La ZONA-SAFARI"
	line "incluye 4 áreas."

	para "Cada zona tiene"
	line "diferentes tipos"
	cont "de #MON. ¡Usa"
	cont "las SAFARI BALL"
	cont "para atraparlos!"

	para "¡Si agotas el"
	line "tiempo o las"
	cont "SAFARI BALL, el"
	cont "juego se dará"
	cont "por terminado!"

	para "¡Antes de ir,"
	line "abre una nueva"
	cont "CAJA #MON"
	cont "y tendrás más"
	cont "sitio para nuevos"
	cont "#MON!"
	done

_SafariZoneGateSafariZoneWorker2YoureARegularHereText::
	text "¡Perdona, vienes"
	line "mucho por aquí!"
	done

_SafariZoneLowCostText1::
	text_start

	para "Bueno, está bien,"
	line "págame lo que"
	cont "tengas."
	prompt

_SafariZoneLowCostText2::
	text "Pero no puedo"
	line "darte las 30"
	cont "BALLs."
	done

_SafariZoneLowCostText3::
	text_start

	para "Qué pesadez, ¿eh?"

	para "Vale, entra"
	line "gratis, ¡pero"
	cont "solo esta vez!@"
	text_end

_SafariZoneLowCostText4::
	text_start
	done

_SafariZoneLowCostText5::
	text "Lo siento, hay que"
	line "pagar para"
	cont "entrar."
	done

_SafariZoneLowCostText6::
	text "¡No puedes entrar"
	line "sin pagar!"
	done

_SafariZoneLowCostText7::
	text "¡Que sin dinero no"
	line "se entra!"
	done

_SafariZoneLowCostText8::
	text "¡Léeme los labios:"
	line "NO! ¿Lo pillas?"
	done
