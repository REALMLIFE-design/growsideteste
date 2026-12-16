class_name CandeeiroDoSeguro
extends RefCounted

const PRECO_CANDEEIRO := 1594
const GORJETA_CANDEEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANDEEIRO)
	comprada = true

static func gorjeta_candeeiro() -> int:
	return GORJETA_CANDEEIRO if comprada else 0
