class_name PaninhoDoBarrilNovoDoAdego
extends RefCounted

## Fatia 3160: o paninho do barril novo do adego de flanela limpa enxugou o barril recém encerado antes da festa e a visita que passou o paninho do barril novo recebeu o brinde da casa por cuidado e cada visita rendia prata

const PRECO_PANINHOBARRILNOVO := 8329
const GORJETA_PANINHOBARRILNOVO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PANINHOBARRILNOVO)
	comprada = true

static func gorjeta_paninhobarrilnovo() -> int:
	return GORJETA_PANINHOBARRILNOVO if comprada else 0
