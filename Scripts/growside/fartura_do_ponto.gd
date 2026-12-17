class_name FarturaDoPonto
extends RefCounted

const PRECO_FARTURA := 2116
const GORJETA_FARTURA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FARTURA)
	comprada = true

static func gorjeta_fartura() -> int:
	return GORJETA_FARTURA if comprada else 0
