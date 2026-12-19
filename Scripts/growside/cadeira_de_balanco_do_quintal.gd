class_name CadeiraDeBalancoDoQuintal
extends RefCounted

## Fatia 1286: a cadeira de balanço na varanda do quintal balançava devagar no vento da tarde e a visita que sentava nela cochilava feliz e cada visita rendia prata

const PRECO_BALANCO := 2707
const GORJETA_BALANCO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALANCO)
	comprada = true

static func gorjeta_balanco() -> int:
	return GORJETA_BALANCO if comprada else 0
