class_name BombachaDoPonto
extends RefCounted

const PRECO_BOMBACHA := 1771
const GORJETA_BOMBACHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BOMBACHA)
	comprada = true

static func gorjeta_bombacha() -> int:
	return GORJETA_BOMBACHA if comprada else 0