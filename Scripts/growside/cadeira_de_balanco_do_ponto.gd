class_name CadeiraDeBalancoDoPonto
extends RefCounted

## Fatia 1377: a cadeira de balanço na varanda do ponto embalava a sesta do dono e a visita que sentava na cadeira de balanço ficava a tarde toda sem ver o tempo passar e cada visita rendia prata

const PRECO_BALANCO := 2980
const GORJETA_BALANCO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALANCO)
	comprada = true

static func gorjeta_balanco() -> int:
	return GORJETA_BALANCO if comprada else 0
