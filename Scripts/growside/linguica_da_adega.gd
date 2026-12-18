class_name LinguicaDaAdega
extends RefCounted

## Fatia 1790: a linguiça da adega assava na grelha da entrada e o fregues que provava a linguiça da adega pedia a dose da casa pra acompanhar e cada visita rendia prata

const PRECO_linguica := 4219
const GORJETA_linguica := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_linguica)
	comprada = true

static func gorjeta_linguica() -> int:
	return GORJETA_linguica if comprada else 0
