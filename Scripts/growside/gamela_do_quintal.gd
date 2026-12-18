class_name GamelaDoQuintal
extends RefCounted

## Fatia 2701: a gamela de madeira no quintal lavava a louca do almoço e a visita que chegava na hora da lavagem levava o assado da tarde e cada visita rendia prata

const PRECO_GAMELA := 6952
const GORJETA_GAMELA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GAMELA)
	comprada = true

static func gorjeta_gamela() -> int:
	return GORJETA_GAMELA if comprada else 0
