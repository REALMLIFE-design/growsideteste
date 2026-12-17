class_name TorradeiraDoVip
extends RefCounted

const PRECO_TORRADEIRA := 1561
const GORJETA_TORRADEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TORRADEIRA)
	comprada = true

static func gorjeta_torradeira() -> int:
	return GORJETA_TORRADEIRA if comprada else 0
