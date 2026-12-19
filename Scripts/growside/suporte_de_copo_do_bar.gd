class_name SuporteDeCopoDoBar
extends RefCounted

## Fatia 2333: suporte de copo enxergava a ordem e cada visita rendia prata

const PRECO_SUPCOPO := 5848
const GORJETA_SUPCOPO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SUPCOPO)
	comprada = true

static func gorjeta_supcopo() -> int:
	return GORJETA_SUPCOPO if comprada else 0
