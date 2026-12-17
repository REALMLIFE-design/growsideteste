class_name EscumadeiraDaSede
extends RefCounted

const PRECO_ESCUMADEIRA := 2377
const GORJETA_ESCUMADEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESCUMADEIRA)
	comprada = true

static func gorjeta_sede() -> int:
	return GORJETA_ESCUMADEIRA if comprada else 0
