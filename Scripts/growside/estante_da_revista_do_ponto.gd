class_name EstanteDaRevistaDoPonto
extends RefCounted

## Fatia 2907: a estante da revista do ponto de madeira clara guardava os titulares da semana e a visita que esperou a van folheando a estante da revista sabia do placar de cor e cada visita rendia prata

const PRECO_ESTANTEREVISTA := 7570
const GORJETA_ESTANTEREVISTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESTANTEREVISTA)
	comprada = true

static func gorjeta_estanterevista() -> int:
	return GORJETA_ESTANTEREVISTA if comprada else 0
