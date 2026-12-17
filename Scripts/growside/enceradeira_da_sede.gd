class_name EnceradeiraDaSede
extends RefCounted

const PRECO_ENCERADEIRA := 2200
const GORJETA_ENCERADEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ENCERADEIRA)
	comprada = true

static func gorjeta_enceradeira() -> int:
	return GORJETA_ENCERADEIRA if comprada else 0
