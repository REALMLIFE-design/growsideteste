class_name PedraDaCalcadaDaEsquina
extends RefCounted

## Fatia 2229: pedra da calcada onde os comparsas assentavam e cada visita rendia prata

const PRECO_PEDRACALC := 5536
const GORJETA_PEDRACALC := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PEDRACALC)
	comprada = true

static func gorjeta_pedracalc() -> int:
	return GORJETA_PEDRACALC if comprada else 0
