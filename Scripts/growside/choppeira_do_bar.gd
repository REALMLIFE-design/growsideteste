class_name ChoppeiraDoBar
extends RefCounted

## Fatia 1763: a choppeira do bar puxava o colarinho perfeito no balcão e o fregues que provava da choppeira do bar pedia a segunda antes de acabar a primeira e cada visita rendia prata

const PRECO_choppeira := 4138
const GORJETA_choppeira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_choppeira)
	comprada = true

static func gorjeta_choppeira() -> int:
	return GORJETA_choppeira if comprada else 0
