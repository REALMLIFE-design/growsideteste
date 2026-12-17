class_name BicadeiraDaSede
extends RefCounted

const PRECO_BICADEIRA := 2527
const GORJETA_BICADEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BICADEIRA)
	comprada = true

static func gorjeta_sede() -> int:
	return GORJETA_BICADEIRA if comprada else 0
