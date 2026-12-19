class_name GarrafaDeTermicaDoBar
extends RefCounted

## Fatia 2398: Garrafa termica de cafe no balcao do bar e cada visita rendia prata

const PRECO_garrafterm := 6043
const GORJETA_garrafterm := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_garrafterm)
	comprada = true

static func gorjeta_garrafterm() -> int:
	return GORJETA_garrafterm if comprada else 0
