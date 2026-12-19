class_name ForroDeTelhaDoQuintal
extends RefCounted

## Fatia 2176: o forro de telha do quintal abafava o sol na laje de sempre e cada visita rendia prata

const PRECO_FORROTELHA := 5377
const GORJETA_FORROTELHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORROTELHA)
	comprada = true

static func gorjeta_forrotelha() -> int:
	return GORJETA_FORROTELHA if comprada else 0
