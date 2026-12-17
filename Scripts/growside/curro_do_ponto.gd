class_name CurroDoPonto
extends RefCounted

const PRECO_CURRO := 1849
const GORJETA_CURRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CURRO)
	comprada = true

static func gorjeta_curro() -> int:
	return GORJETA_CURRO if comprada else 0
