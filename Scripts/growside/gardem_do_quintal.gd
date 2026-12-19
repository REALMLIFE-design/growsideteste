class_name GardemDoQuintal
extends RefCounted

## Fatia 2201: o gardem do quintal cercava a horta na linha de sempre e cada visita rendia prata

const PRECO_GARDEM := 5452
const GORJETA_GARDEM := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GARDEM)
	comprada = true

static func gorjeta_gardem() -> int:
	return GORJETA_GARDEM if comprada else 0
