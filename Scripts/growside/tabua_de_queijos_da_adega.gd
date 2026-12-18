class_name TábuaDeQueijosDaAdega
extends RefCounted

## Fatia 1395: a tábua de queijos no balcão da adega apresentava a serra da canastra em fatias e o fregues que montava a tábua pro cliente virava mestre do tira-gosto e cada visita rendia prata

const PRECO_TABUA := 3034
const GORJETA_TABUA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TABUA)
	comprada = true

static func gorjeta_tabua() -> int:
	return GORJETA_TABUA if comprada else 0
