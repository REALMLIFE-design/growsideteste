class_name MoinhoDeVentoSolarDoQuintal
extends RefCounted

## Fatia 1381: o moinho de vento de garrafa no meio da horta do quintal espantava o pombo e regava a alface com a mangueira e a visita que via ele girar achava a vila o lugar mais esperto do mundo e cada visita rendia prata

const PRECO_MOINHO := 2992
const GORJETA_MOINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOINHO)
	comprada = true

static func gorjeta_moinho() -> int:
	return GORJETA_MOINHO if comprada else 0
