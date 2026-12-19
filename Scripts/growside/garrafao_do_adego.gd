class_name GarrafaoDoAdego
extends RefCounted

## Fatia 2790: o garrafao do adego cheio guardava o vinho da colheita da serra e a visita que levava o garrafao vazio voltava com o cheiro do vinho novo no bucho e cada visita rendia prata

const PRECO_GARRAFAO := 7219
const GORJETA_GARRAFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GARRAFAO)
	comprada = true

static func gorjeta_garrafao() -> int:
	return GORJETA_GARRAFAO if comprada else 0
