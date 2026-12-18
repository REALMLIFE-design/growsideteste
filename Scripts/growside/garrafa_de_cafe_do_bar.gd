class_name GarrafaDeCafeDoBar
extends RefCounted

## Fatia 2783: a garrafa de cafe do bar guardava o cafe preto da madrugada do jogador e a visita que pedia o cafe da garrafa contava a noite mal dormida e cada visita rendia prata

const PRECO_GARRAFACAFE := 7198
const GORJETA_GARRAFACAFE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GARRAFACAFE)
	comprada = true

static func gorjeta_garrafacafe() -> int:
	return GORJETA_GARRAFACAFE if comprada else 0
