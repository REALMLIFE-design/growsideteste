class_name CajueiroDoQuintal
extends RefCounted

const PRECO_CAJUEIRO := 2158
const GORJETA_CAJUEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAJUEIRO)
	comprada = true

static func gorjeta_cajueiro() -> int:
	return GORJETA_CAJUEIRO if comprada else 0
