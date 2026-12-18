class_name GarrafaTérmicaDoBar
extends RefCounted

## Fatia 1543: a garrafa térmica do bar guardava o café da mesa de dominó e a visita que servia o cafezinho dos amigos ficava mais uma rodada e cada visita rendia prata

const PRECO_termica := 3478
const GORJETA_termica := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_termica)
	comprada = true

static func gorjeta_termica() -> int:
	return GORJETA_termica if comprada else 0
