class_name ViveiroDoQuintal
extends RefCounted

const PRECO_VIVEIRO := 1696
const GORJETA_VIVEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VIVEIRO)
	comprada = true

static func gorjeta_viveiro() -> int:
	return GORJETA_VIVEIRO if comprada else 0
