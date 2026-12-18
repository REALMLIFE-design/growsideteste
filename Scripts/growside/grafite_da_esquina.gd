class_name GrafiteDaEsquina
extends RefCounted

## Fatia 1289: o grafite do menino de boné no muro da esquina virava ponto de foto e a visita tirava retrato e contava que veio pela arte e cada visita rendia prata

const PRECO_GRAFITE := 2716
const GORJETA_GRAFITE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GRAFITE)
	comprada = true

static func gorjeta_grafite() -> int:
	return GORJETA_GRAFITE if comprada else 0
