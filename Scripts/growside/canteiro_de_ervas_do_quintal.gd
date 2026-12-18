class_name CanteiroDeErvasDoQuintal
extends RefCounted

## Fatia 2091: o canteiro de ervas do quintal temperou o almoço da casa com o cheiro forte de sempre e a visita que colheu no canteiro de ervas do quintal e cada visita rendia prata

const PRECO_CANTEERVAS := 5122
const GORJETA_CANTEERVAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANTEERVAS)
	comprada = true

static func gorjeta_canteervas() -> int:
	return GORJETA_CANTEERVAS if comprada else 0
