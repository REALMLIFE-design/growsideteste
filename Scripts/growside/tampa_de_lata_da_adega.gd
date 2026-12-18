class_name TampaDeLataDaAdega
extends RefCounted

## Fatia 1735: a tampa de lata da adega fechava o galão da dose da semana e o fregues que ouvia a tampa de lata da adega bater já pedia o copo e cada visita rendia prata

const PRECO_tampalata := 4054
const GORJETA_tampalata := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tampalata)
	comprada = true

static func gorjeta_tampalata() -> int:
	return GORJETA_tampalata if comprada else 0
