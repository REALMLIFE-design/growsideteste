class_name MacieiraDoQuintal
extends RefCounted

const PRECO_MACIEIRA := 1654
const GORJETA_MACIEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MACIEIRA)
	comprada = true

static func gorjeta_macieira() -> int:
	return GORJETA_MACIEIRA if comprada else 0
