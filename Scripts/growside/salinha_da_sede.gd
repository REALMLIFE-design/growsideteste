class_name SalinhaDaSede
extends RefCounted

const PRECO_SALINHA := 2122
const GORJETA_SALINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SALINHA)
	comprada = true

static func gorjeta_salinha() -> int:
	return GORJETA_SALINHA if comprada else 0
