class_name PipocaDoBar
extends RefCounted

## Fatia 2338: pipoca quente acompanhava a cerveja e cada visita rendia prata

const PRECO_POPCABAR := 5863
const GORJETA_POPCABAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_POPCABAR)
	comprada = true

static func gorjeta_popcabar() -> int:
	return GORJETA_POPCABAR if comprada else 0
