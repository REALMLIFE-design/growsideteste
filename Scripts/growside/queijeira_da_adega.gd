class_name QueijeiraDaAdega
extends RefCounted

## Fatia 1375: a queijeira de telha no balcão da adega mantinha o queijo coalho na temperatura certa e o fregues que espetava o palito de queijo já pedia a gelada e cada visita rendia prata

const PRECO_QUEIJEIRA := 2974
const GORJETA_QUEIJEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_QUEIJEIRA)
	comprada = true

static func gorjeta_queijeira() -> int:
	return GORJETA_QUEIJEIRA if comprada else 0
