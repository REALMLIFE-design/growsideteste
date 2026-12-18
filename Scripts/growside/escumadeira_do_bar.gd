class_name EscumadeiraDoBar
extends RefCounted

## Fatia 1673: a escumadeira do bar tirava a espuma da fritura do balcão e o fregues que via a escumadeira do bar em ação pedia a porção de novo e cada visita rendia prata

const PRECO_escumadeira := 3868
const GORJETA_escumadeira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_escumadeira)
	comprada = true

static func gorjeta_escumadeira() -> int:
	return GORJETA_escumadeira if comprada else 0
