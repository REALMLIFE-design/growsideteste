class_name LaranjeiraDoQuintal
extends RefCounted

const PRECO_LARANJEIRA := 2008
const GORJETA_LARANJEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LARANJEIRA)
	comprada = true

static func gorjeta_laranjeira() -> int:
	return GORJETA_LARANJEIRA if comprada else 0
