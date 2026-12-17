class_name CuiasDaPlaca
extends RefCounted

const PRECO_CUIAS := 1786
const GORJETA_CUIAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CUIAS)
	comprada = true

static func gorjeta_cuias() -> int:
	return GORJETA_CUIAS if comprada else 0