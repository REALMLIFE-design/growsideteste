class_name GarrafaTermicaDoPonto
extends RefCounted

## Fatia 1327: a garrafa térmica listrada no balcão do ponto mantinha o café quente a tarde toda e a visita que chegava atrasada ainda bebia o café quentinho e cada visita rendia prata

const PRECO_TERMICA := 2830
const GORJETA_TERMICA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TERMICA)
	comprada = true

static func gorjeta_termica() -> int:
	return GORJETA_TERMICA if comprada else 0
