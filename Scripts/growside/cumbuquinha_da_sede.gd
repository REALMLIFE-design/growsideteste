class_name CumbuquinhaDaSede
extends RefCounted

const PRECO_CUMBUQUINHA := 2449
const GORJETA_CUMBUQUINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CUMBUQUINHA)
	comprada = true

static func gorjeta_sede() -> int:
	return GORJETA_CUMBUQUINHA if comprada else 0
