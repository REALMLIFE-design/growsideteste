class_name BromeliaDoQuintal
extends RefCounted

## Fatia 1821: a bromélia do quintal florescia no tronco da árvore velha e a visita que olhava a bromélia do quintal descobria o colibri de manhã e cada visita rendia prata

const PRECO_bromelia := 4312
const GORJETA_bromelia := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bromelia)
	comprada = true

static func gorjeta_bromelia() -> int:
	return GORJETA_bromelia if comprada else 0
