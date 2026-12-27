_SilphCo11FSilphPresidentText::
	text "PRESIDENTE:"
	line "¡Gracias por"
	cont "salvar a SILPH!"

	para "¡Jamás olvidaré"
	line "que nos salvaste"
	cont "en este peligroso"
	cont "momento!"

	para "¡Me gustaría"
	line "agradecértelo"
	cont "de alguna forma!"

	para "Como soy rico,"
	line "¡puedo darte"
	cont "lo que quieras!"

	para "¡Toma, puede que"
	line "te interese!"
	prompt

_SilphCo11FSilphPresidentReceivedMasterBallText::
	text "¡<PLAYER> ganó"
	line "@"
	text_ram wStringBuffer
	text "!@"
	text_end

_SilphCo11FSilphPresidentMasterBallDescriptionText::
	text "PRESIDENTE: ¡No"
	line "puedes comprarla"
	cont "en ningún sitio!"

	para "¡Es nuestro"
	line "prototipo secreto"
	cont "de la"
	cont "MASTER BALL!"

	para "¡Puede atrapar a"
	line "cualquier tipo"
	cont "de #MON!"

	para "Pero mejor que"
	line "no se lo digas"
	cont "a nadie."
	done

_SilphCo11FSilphPresidentNoRoomText::
	text "No tienes sitio"
	line "para esto."
	done

_SilphCo11FBeautyText::
	text "SECRETARIA:"
	line "¡Gracias por"
	cont "salvarnos!"

	para "Admiramos"
	line "tu valor."
	done

_SilphCo11FGiovanniText::
	text "¡Ah, <PLAYER>! ¡Nos"
	line "volvemos a ver!"

	para "El PRESIDENTE y yo"
	line "tratamos un"
	cont "negocio vital."

	para "No metas las"
	line "narices en"
	cont "asuntos de"
	cont "mayores..."

	para "o vas a saber lo"
	line "que es el dolor."
	done

_SilphCo11FGiovanniILostAgainText::
	text "¡¡Arrg!! ¿¡He"
	line "vuelto a perder!?"
	prompt

_SilphCo11FGiovanniYouRuinedOurPlansText::
	text "¡Qué mal!"
	line "¡Arruinaste"
	cont "nuestros planes"
	cont "con respecto a"
	cont "SILPH!"

	para "¡Pero el TEAM"
	line "ROCKET no caerá"
	cont "jamás!"

	para "¡<PLAYER>, no"
	line "olvides jamás"
	cont "que todos los"
	cont "#MON son"
	cont "para el"
	cont "TEAM ROCKET!"

	para "¡Ahora debo irme,"
	line "pero volveré!"
	done

_SilphCo11FRocket2BattleText::
	text "¡Alto! ¿Tienes"
	line "una cita con"
	cont "mi JEFE?"
	done

_SilphCo11FRocket2EndBattleText::
	text "¡Auch!"
	line "¡Derribado!"
	prompt

_SilphCo11FRocket2AfterBattleText::
	text "Ten cuidado,"
	line "¡Los #MON"
	cont "de mi JEFE son"
	cont "terribles!"
	done
