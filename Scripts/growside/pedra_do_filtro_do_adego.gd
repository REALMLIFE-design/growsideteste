class_name PedraDoFiltroDoAdego
extends RefCounted

## Fatia 2900: a pedra do filtro do adego de ceramica queimada assentava no funil do balcao e a visita que esperou o café coado na pedra do filtro provou o melhor da casa e cada visita rendia prata

const PRECO_PEDRAFILTRO := 7549
const GORJETA_PEDRAFILTRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PEDRAFILTRO)
	comprada = true

static func gorjeta_pedrafiltro() -> int:
	return GORJETA_PEDRAFILTRO if comprada else 0
