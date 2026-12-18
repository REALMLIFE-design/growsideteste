class_name PrateleiraDoBar
extends RefCounted

## Fatia 1648: a prateleira do bar enfileirava a garrafa do rótulo antigo no fundo iluminado do balcão e o fregues que apontava na prateleira pedia a dose rara e cada visita rendia prata

const PRECO_prateleira := 3793
const GORJETA_prateleira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_prateleira)
	comprada = true

static func gorjeta_prateleira() -> int:
	return GORJETA_prateleira if comprada else 0
