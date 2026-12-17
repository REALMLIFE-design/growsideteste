class_name MinuanoDaAdega
extends RefCounted

const PRECO_MINUANO := 1783
const GORJETA_MINUANO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MINUANO)
	comprada = true

static func gorjeta_minuano() -> int:
	return GORJETA_MINUANO if comprada else 0