_LancesRoomLanceBeforeBattleText::
	text "¡Ah! ¡He oído"
	line "hablar de ti,"
	cont "<PLAYER>!"

	para "¡Yo lidero el ALTO"
	line "MANDO! ¡Soy"
	cont "LANCE, domador de"
	cont "dragones!"

	para "¡Los dragones son"
	line "#MON míticos!"

	para "¡Cuesta atraparlos"
	line "y criarlos, pero"
	cont "su poder es"
	cont "superior!"

	para "¡Son casi"
	line "indestructibles!"

	para "Bueno, ¿listo para"
	line "perder?"

	para "¡Tu reto en la"
	line "LIGA termina"
	cont "conmigo, <PLAYER>!"
	done

_LancesRoomLanceEndBattleText::
	text "¡Pues sí!"

	para "¡Odio admitirlo,"
	line "pero eres un"
	cont "auténtico maestro"
	cont "de #MON!"
	prompt

_LancesRoomLanceAfterBattleText::
	text "¡<PLAYER>, sigo"
	line "sin poder creerme"
	cont "que mis dragones"
	cont "hayan sucumbido a"
	cont "tus ataques!"

	para "¡Ahora eres el"
	line "campeón de la"
	cont "LIGA #MON!"

	para "...O, podrías"
	line "haberlo sido,"
	cont "pero te espera "
	cont "otro desafío."

	para "¡Deberás luchar"
	line "contra otro"
	cont "entrenador!"
	cont "Su nombre es..."

	para "¡<RIVAL>!"
	line "¡Él derrotó"
	cont "al ALTO MANDO"
	cont "antes que tú!"

	para "¡Es el auténtico"
	line "campeón de la"
	cont "LIGA #MON!@"
	text_end
