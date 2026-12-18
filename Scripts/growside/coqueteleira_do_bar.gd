class_name CoqueteleiraDoBar
extends RefCounted

## Fatia 1758: a coqueteleira do bar girava o drinque da casa no balcão e o fregues que pedia a coqueteleira do bar brindava com o drinque da noite e cada visita rendia prata

const PRECO_coqueteleira := 4123
const GORJETA_coqueteleira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_coqueteleira)
	comprada = true

static func gorjeta_coqueteleira() -> int:
	return GORJETA_coqueteleira if comprada else 0
