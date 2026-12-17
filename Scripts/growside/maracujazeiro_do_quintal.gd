class_name MaracujazeiroDoQuintal
extends RefCounted

const PRECO_MARACUJAZEIRO := 2236
const GORJETA_MARACUJAZEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MARACUJAZEIRO)
	comprada = true

static func gorjeta_maracujazeiro() -> int:
	return GORJETA_MARACUJAZEIRO if comprada else 0
