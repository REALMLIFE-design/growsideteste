class_name GarrafaoDoBar
extends RefCounted

## Fatia 2248: garrafao do bar que servia a mesa inteira e cada visita rendia prata

const PRECO_GARRAFAO := 5593
const GORJETA_GARRAFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GARRAFAO)
	comprada = true

static func gorjeta_garrafao() -> int:
	return GORJETA_GARRAFAO if comprada else 0
