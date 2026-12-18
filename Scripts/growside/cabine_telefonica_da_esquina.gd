class_name CabineTelefonicaDaEsquina
extends RefCounted

## Fatia 2259: cabine telefonica onde se fechava o trato e cada visita rendia prata

const PRECO_CABINETEL := 5626
const GORJETA_CABINETEL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CABINETEL)
	comprada = true

static func gorjeta_cabinetel() -> int:
	return GORJETA_CABINETEL if comprada else 0
