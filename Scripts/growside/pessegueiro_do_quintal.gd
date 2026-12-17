class_name PessegueiroDoQuintal
extends RefCounted

const PRECO_PESSEGUEIRO := 1969
const GORJETA_PESSEGUEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PESSEGUEIRO)
	comprada = true

static func gorjeta_pessegueiro() -> int:
	return GORJETA_PESSEGUEIRO if comprada else 0
