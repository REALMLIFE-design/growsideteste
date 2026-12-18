class_name IscaDoBar
extends RefCounted

## Fatia 1798: a isca do bar chegava crocante no palito da tábua e o fregues que pinicava a isca do bar pedia a dose gelada pra acompanhar e cada visita rendia prata

const PRECO_isca := 4243
const GORJETA_isca := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_isca)
	comprada = true

static func gorjeta_isca() -> int:
	return GORJETA_isca if comprada else 0
