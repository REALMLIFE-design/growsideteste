class_name JaboticabeiraDoQuintal
extends RefCounted

const PRECO_JABOTICABEIRA := 2266
const GORJETA_JABOTICABEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JABOTICABEIRA)
	comprada = true

static func gorjeta_jaboticabeira() -> int:
	return GORJETA_JABOTICABEIRA if comprada else 0
