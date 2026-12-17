class_name CafezeiroDoPonto
extends RefCounted

const PRECO_CAFEZEIRO := 2044
const GORJETA_CAFEZEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAFEZEIRO)
	comprada = true

static func gorjeta_cafezeiro() -> int:
	return GORJETA_CAFEZEIRO if comprada else 0
