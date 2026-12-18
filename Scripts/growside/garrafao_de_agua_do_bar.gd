class_name GarrafaoDeAguaDoBar
extends RefCounted

## Fatia 2143: o garrafão de água do bar abastecia o balcão no galão de sempre e cada visita rendia prata

const PRECO_GARRAFAGUA := 5278
const GORJETA_GARRAFAGUA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GARRAFAGUA)
	comprada = true

static func gorjeta_garrafaagua() -> int:
	return GORJETA_GARRAFAGUA if comprada else 0
