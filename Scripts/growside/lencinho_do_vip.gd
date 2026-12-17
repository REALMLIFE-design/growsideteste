class_name LencinhoDoVip
extends RefCounted

const PRECO_LENCINHO := 2392
const GORJETA_LENCINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LENCINHO)
	comprada = true

static func gorjeta_vip() -> int:
	return GORJETA_LENCINHO if comprada else 0
