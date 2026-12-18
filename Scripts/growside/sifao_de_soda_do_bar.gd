class_name SifaoDeSodaDoBar
extends RefCounted

## Fatia 2133: o sifão de soda do bar servia o gás da garrafa no copo de sempre e cada visita rendia prata

const PRECO_SIFAOSODA := 5248
const GORJETA_SIFAOSODA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SIFAOSODA)
	comprada = true

static func gorjeta_sifaosoda() -> int:
	return GORJETA_SIFAOSODA if comprada else 0
