class_name AbacaxiDoQuintal
extends RefCounted

const PRECO_ABACAXI := 2197
const GORJETA_ABACAXI := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ABACAXI)
	comprada = true

static func gorjeta_abacaxi() -> int:
	return GORJETA_ABACAXI if comprada else 0
