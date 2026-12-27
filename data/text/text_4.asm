_FileDataDestroyedText::
	text "¡Destruidos datos"
	line "del archivo!"
	prompt

_WouldYouLikeToSaveText::
	text "¿Quieres GUARDAR"
	line "el juego?"
	done

_SavingText::
	text "Guardando..."
	done

_GameSavedText::
	text "¡<PLAYER>"
	line "guardó el juego!"
	done

_OlderFileWillBeErasedText::
	text "Será borrado el"
	line "archivo anterior."
	cont "¿De acuerdo?"
	done

_WhenYouChangeBoxText::
	text "Si cambias una"
	line "CAJA de <PKMN>,"
	cont "sus datos serán"
	cont "guardados."

	para "¿Estás de"
	line "acuerdo?"
	done

_ChooseABoxText::
	text "Elige una CAJA"
	line "de <PKMN>.@"
	text_end

_EvolvedText::
	text "¡@"
	text_ram wStringBuffer
	text " evol."
	done

_IntoText::
	text_start
	line "en @"
	text_ram wNameBuffer
	text "!"
	done

_StoppedEvolvingText::
	text "¿Eh? ¡@"
	text_ram wStringBuffer
	text_start
	line "dejó de"
	cont "evolucionar!"
	prompt
