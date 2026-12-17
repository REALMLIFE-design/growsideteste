class_name MaracazinhoDaPlaca
extends RefCounted

const PRECO_MARACAZINHO := 2308
const GORJETA_MARACAZINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MARACAZINHO)
	comprada = true

static func gorjeta_maracazinho() -> int:
	return GORJETA_MARACAZINHO if comprada else 0
