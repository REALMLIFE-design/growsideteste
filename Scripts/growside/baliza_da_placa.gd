class_name BalizaDaPlaca
extends RefCounted

const PRECO_BALIZA := 1627
const GORJETA_BALIZA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALIZA)
	comprada = true

static func gorjeta_baliza() -> int:
	return GORJETA_BALIZA if comprada else 0
