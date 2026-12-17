class_name FumaceiroDoVip
extends RefCounted

const PRECO_FUMACEIRO := 2104
const GORJETA_FUMACEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FUMACEIRO)
	comprada = true

static func gorjeta_fumaceiro() -> int:
	return GORJETA_FUMACEIRO if comprada else 0
