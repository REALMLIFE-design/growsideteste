class_name BrinquedoDeCordaDoQuintal
extends RefCounted

## Fatia 2181: o brinquedo de corda do quintal balancava no vento e cada visita rendia prata

const PRECO_BRINCCORDA := 5392
const GORJETA_BRINCCORDA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BRINCCORDA)
	comprada = true

static func gorjeta_brinccorda() -> int:
	return GORJETA_BRINCCORDA if comprada else 0
