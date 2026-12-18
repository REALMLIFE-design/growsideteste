class_name EspetoDeCarneDoQuintal
extends RefCounted

## Fatia 2151: o espeto de carne do quintal assava o churrasco de domingo na brasa de sempre e cada visita rendia prata

const PRECO_ESPETCARNE := 5302
const GORJETA_ESPETCARNE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESPETCARNE)
	comprada = true

static func gorjeta_espetcarne() -> int:
	return GORJETA_ESPETCARNE if comprada else 0
