class_name ChaleiraDeFumacaDoQuintal
extends RefCounted

## Fatia 1406: a chaleira de fumaça no fogão a lenha do quintal cantava a hora do café e a visita que ouvia o assobio da chaleira já puxava a cadeira pra mesa e cada visita rendia prata

const PRECO_CHALEIRA := 3067
const GORJETA_CHALEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHALEIRA)
	comprada = true

static func gorjeta_chaleira() -> int:
	return GORJETA_CHALEIRA if comprada else 0
