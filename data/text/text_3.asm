_EnemyAppearedText::
	text "¡@"
	text_ram wEnemyMonNick
	text_start
	line "apareció!"
	prompt

_TrainerWantsToFightText::
	text "¡@"
	text_ram wTrainerName
	text_start
	line "quiere luchar!"
	prompt

_UnveiledGhostText::
	text "¡El SCOPE SILPH"
	line "reveló la"
	cont "identidad"
	cont "del GHOST!"
	prompt

_GhostCantBeIDdText::
	text "¡Maldición! ¡El"
	line "GHOST no puede"
	cont "ser identificado!"
	prompt

_GoText::
	text "¡Ve @"
	text_end

_DoItText::
	text "¡Ataca @"
	text_end

_GetmText::
	text "¡Ataca @"
	text_end

_EnemysWeakText::
	text "¡Está débil!"
	line "¡Ve @"
	text_end

_PlayerMon1Text::
	text_ram wBattleMonNick
	text "!"
	done

_PlayerMon2Text::
	text_ram wBattleMonNick
	text ", @"
	text_end

_EnoughText::
	text "¡Para!@"
	text_end

_OKExclamationText::
	text "¡VALE!@"
	text_end

_GoodText::
	text "¡Bien!@"
	text_end

_ComeBackText::
	text_start
	line "¡Vuelve!@"
	done

; money related
_PickUpPayDayMoneyText::
	text "¡<PLAYER> recogió"
	line "@"
	text_bcd wTotalPayDayMoney, 3 | LEADING_ZEROES | LEFT_ALIGN
	text "¥!"
	prompt

_ClearSaveDataText::
	text "¿Borrar todos los"
	line "datos guardados?"
	done

_WhichFloorText::
	text "¿A qué piso"
	line "quieres ir?"
	done

_SleepingPikachuText1::
	text "No hay ninguna"
	line "respuesta..."
	prompt

_PartyMenuNormalText::
	text "Elige un #MON."
	done

_PartyMenuItemUseText::
	text "¿Usar objeto en"
	line "qué #MON?"
	done

_PartyMenuBattleText::
	text "¿Qué #MON"
	line "quieres utilizar?"
	done

_PartyMenuUseTMText::
	text "¿A qué #MON se"
	line "la enseñas?"
	done

_PartyMenuSwapMonText::
	text "¿Mover #MON"
	line "adónde?"
	done

_PotionText::
	text "¡@"
	text_ram wNameBuffer
	text_start
	line "ha recuperado @"
	text_decimal wHPBarHPDifference, 2, 3
	text "!"
	done

_AntidoteText::
	text "¡@"
	text_ram wNameBuffer
	text " fue"
	line "curado del veneno!"
	done

_ParlyzHealText::
	text "¡@"
	text_ram wNameBuffer
	text_start
	line "no está paraliz.!"
	done

_BurnHealText::
	text "¡@"
	text_ram wNameBuffer
	text_start
	line "fue curado!"
	done

_IceHealText::
	text "¡@"
	text_ram wNameBuffer
	text_start
	line "fue descongelado!"
	done

_AwakeningText::
	text "¡@"	
	text_ram wNameBuffer
	text_start
	line "se despertó!"
	done

_FullHealText::
	text "¡@"
	text_ram wNameBuffer
	text_start
	line "está recuperado!"
	done

_ReviveText::
	text "¡@"
	text_ram wNameBuffer
	text_start
	line "revitalizado!"
	done

_RareCandyText::
	text "¡@"
	text_ram wNameBuffer
	text " subió"
	line "al nivel @"
	text_decimal wCurEnemyLevel, 1, 3
	text "!@"
	text_end

_TurnedOnPC1Text::
	text "<PLAYER> encendió"
	line "el PC."
	prompt

_AccessedBillsPCText::
	text "Accedes al"
	line "PC de BILL."

	para "Accedes al"
	line "Sistema de"
	cont "Almacenamiento"
	cont "de los #MON."
	prompt

_AccessedSomeonesPCText::
	text "Accedes al PC"
	line "de Alguien."

	para "Accedes al"
	line "Sistema de"
	cont "Almacenamiento"
	cont "de los #MON."
	prompt

_AccessedMyPCText::
	text "Accedes a tu PC."

	para "Accedes al"
	line "Sistema de"
	cont "Almacenamiento"
	cont "de Objetos."
	prompt

_TurnedOnPC2Text::
	text "<PLAYER> encendió"
	line "el PC."
	prompt

_WhatDoYouWantText::
	text "¿Qué quieres"
	line "hacer?"
	done

_WhatToDepositText::
	text "¿Qué quieres"
	line "guardar?"
	done

_DepositHowManyText::
	text "¿Cuántos?"
	done

_ItemWasStoredText::
	text_ram wNameBuffer
	text " fue"
	line "guardado vía PC."
	prompt

_NothingToDepositText::
	text "No tienes nada"
	line "para dejar."
	prompt

_NoRoomToStoreText::
	text "No tienes sitio"
	line "donde guardar"
	cont "los objetos."
	prompt

_WhatToWithdrawText::
	text "¿Qué quieres"
	line "retirar?"
	done

_WithdrawHowManyText::
	text "¿Cuántos?"
	done

_WithdrewItemText::
	text "Retirado:"
	line "@"
	text_ram wNameBuffer
	text "."
	prompt

_NothingStoredText::
	text "No hay nada"
	line "almacenado."
	prompt

_CantCarryMoreText::
	text "No puedes llevar"
	line "más objetos."
	prompt

_WhatToTossText::
	text "¿Qué quieres"
	line "tirar?"
	done

_TossHowManyText::
	text "¿Cuántos?"
	done

_AccessedHoFPCText::
	text "Accedido sitio de"
	line "la LIGA #MON."

	para "Accedida la lista"
	line "del HALL de FAMA."
	prompt

_SleepingPikachuText2::
	text "No hay ninguna"
	line "respuesta..."
	prompt

_SwitchOnText::
	text "¡Encender!"
	prompt

_WhatText::
	text "¿Qué?"
	done

_DepositWhichMonText::
	text "¿Dejar qué"
	line "#MON?"
	done

_MonWasStoredText::
	text_ram wStringBuffer
	text " fue"
	line "guardado en la"
	cont "Caja @"
	text_ram wBoxNumString
	text "."
	prompt

_CantDepositLastMonText::
	text "¡No puedes"
	line "guardar el"
	cont "último #MON!"
	prompt

_BoxFullText::
	text "¡Uups! ¡Esta Caja"
	line "está llena de"
	cont "#MON!"
	prompt

_MonIsTakenOutText::
	text "Retirado"
	line "@"
	text_ram wStringBuffer
	text "."
	cont "Recibes"
	cont "@"
	text_ram wStringBuffer
	text "."
	prompt

_NoMonText::
	text "¡Aquí no hay"
	line "ningún #MON!"
	prompt

_CantTakeMonText::
	text "No puedes recoger"
	line "más #MON."

	para "Primero deposita"
	line "algún #MON."
	prompt

_PikachuUnhappyText::
	text_ram wNameBuffer
	text " no"
	line "está contento!"
	prompt

_ReleaseWhichMonText::
	text "¿Qué #MON"
	line "quieres soltar?"
	done

_OnceReleasedText::
	text "Si lo sueltas,"
	line "no volverás a ver"
	cont "a @"
	text_ram wStringBuffer
	text "."
	cont "¿De acuerdo?"
	done

_MonWasReleasedText::
	text_ram wStringBuffer
	text " fue"
	line "liberado. ¡Adiós"
	cont "@"
	text_ram wStringBuffer
	text "!"
	prompt

_RequireCoinCaseText::
	text "¡Se requiere un"
	line "MONEDERO!@"
	text_end

_ExchangeCoinsForPrizesText::
	text "Intercambiamos"
	line "tus fichas por"
	cont "premios."
	prompt

_WhichPrizeText::
	text "¿Qué premio"
	line "quieres?"
	done

_HereYouGoText::
	text "¡Aquí tienes!@"
	text_end

_SoYouWantPrizeText::
	text "Bien, ¿quieres"
	line "@"
	text_ram wNameBuffer
	text "?"
	done

_SorryNeedMoreCoinsText::
	text "Perdón, necesitas"
	line "más fichas.@"
	text_end

_OopsYouDontHaveEnoughRoomText::
	text "¡Uups! No tienes"
	line "bastante sitio.@"
	text_end

_OhFineThenText::
	text "Bueno. Muy bien.@"
	text_end

_GetDexRatedText::
	text "¿Quieres evaluar"
	line "tu #DEX?"
	done

_ClosedOaksPCText::
	text "Cerrado enlace al"
	line "PC del PROF. OAK.@"
	text_end

_AccessedOaksPCText::
	text "Accedes al PC"
	line "del PROF.OAK."

	para "Accedes al Sist."
	line "de Evaluación de"
	cont "la #DEX."
	prompt

_ExpressionText::
	text "Esta expresión es"
	line "la n.º @"
	text_decimal wExpressionNumber, 1, 2
	text "."
	prompt

_NotEnoughMemoryText::
	text "No hay memoria en"
	line "la Edición"
	cont "Amarilla."
	done

_OakSpeechText1::
	text "¡Hola a todos!"
	line "¡Bienvenidos al"
	cont "mundo de #MON!"

	para "¡Me llamo OAK!"
	line "¡Pero la gente me"
	cont "llama el PROFESOR"
	cont "#MON!"
	prompt

_OakSpeechText2A::
	text "¡Este mundo está"
	line "habitado por unas"
	cont "criaturas"
	cont "llamadas #MON!@"
	text_end

_OakSpeechText2B::
	text_start

	para "Para algunos, los"
	line "#MON son"
	cont "mascotas. Pero"
	cont "otros los usan"
	cont "para pelear."

	para "En cuanto a mí..."

	para "Estudio a los"
	line "#MON como"
	cont "profesión."
	prompt

_IntroducePlayerText::
	text "Pero primero dime"
	line "cómo te llamas."
	prompt

_IntroduceRivalText::
	text "Este es mi nieto."
	line "Él ha sido tu"
	cont "rival desde que"
	cont "eras un niño."

	para "...Mmm, ¿podrías"
	line "decirme cómo se"
	cont "llama?"
	prompt

_OakSpeechText3::
	text "¡<PLAYER>!"

	para "¡Tu propia"
	line "leyenda #MON"
	cont "está a punto de"
	cont "comenzar!"

	para "¡Te espera un"
	line "mundo de sueños"
	cont "y aventuras con"
	cont "los #MON!"
	cont "¡Adelante!"
	done

_DoYouWantToNicknameText::
	text "¿Quieres darle"
	line "un mote a tu"
	cont "@"
	text_ram wNameBuffer
	text "?"
	done

_YourNameIsText::
	text "¡Bien! ¡Tu nombre"
	line "es <PLAYER>!"
	prompt

_HisNameIsText::
	text "¡Ah, sí! ¡Ahora"
	line "lo recuerdo! ¡Se"
	cont "llama <RIVAL>!"
	prompt

_WillBeTradedText::
	text_ram wNameOfPlayerMonToBeTraded
	text " y"
	line "@"
	text_ram wNameBuffer
	text_start
	cont "serán cambiados."
	done

_Colosseum3MonsText::
	text "¡Necesitas 3"
	line "#MON para"
	cont "luchar!"
	prompt

_ColosseumMewText::
	text "¡Lo siento, MEW no"
	line "puede participar!"
	prompt

_ColosseumDifferentMonsText::
	text "¡Todos tus #MON"
	line "deben ser"
	cont "distintos!"
	prompt

_ColosseumMaxL55Text::
	text "¡Ningún #MON"
	line "puede superar"
	cont "N55!"
	prompt

_ColosseumMinL50Text::
	text "¡Todos los #MON"
	line "deben ser N50 o"
	cont "más!"
	prompt

_ColosseumTotalL155Text::
	text "¡Tus niveles suman"
	line "más de 155!"
	prompt

_ColosseumMaxL30Text::
	text "¡Ningún #MON"
	line "puede superar"
	cont "N30!"
	prompt

_ColosseumMinL25Text::
	text "¡Todos los #MON"
	line "deben ser N25 o"
	cont "más!"
	prompt

_ColosseumTotalL80Text::
	text "¡Tus niveles suman"
	line "más de 80!"
	prompt

_ColosseumMaxL20Text::
	text "¡Ningún #MON"
	line "puede superar"
	cont "N20!"
	prompt

_ColosseumMinL15Text::
	text "¡Todos los #MON"
	line "deben ser N15 o"
	cont "más!"
	prompt

_ColosseumTotalL50Text::
	text "¡Tus niveles suman"
	line "más de 50!"
	prompt

_ColosseumHeightText::
	text_ram wNameBuffer
	text " mide"
	line "más de 2 metros!"
	prompt

_ColosseumWeightText::
	text_ram wNameBuffer
	text " pesa"
	line "más de 20 kilos!"
	prompt

_ColosseumEvolvedText::
	text_ram wNameBuffer
	text " es un"
	line "#MON"
	cont "evolucionado!"
	prompt

_ColosseumIneligibleText::
	text "Tu rival no cumple"
	line "las normas."
	prompt

_ColosseumWhereToText::
	text "¿Adónde te"
	line "gustaría ir?"
	done

_ColosseumPleaseWaitText::
	text "Vale, un momento"
	line "por favor."
	done

_ColosseumCanceledText::
	text "El enlace fue"
	line "cancelado."
	done

_ColosseumVersionText::
	text "Las ediciones de"
	line "los juegos no"
	cont "coinciden."
	prompt

_TextIDErrorText::
	text_decimal hTextID, 1, 2
	text " error."
	done

_ContCharText::
	text "<_CONT>@"
	text_end

_NoPokemonText::
	text "¡Aquí no hay"
	line "ningún #MON!"
	prompt
