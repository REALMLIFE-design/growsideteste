class_name SelinhoDoSeguro
extends RefCounted

const PRECO_SELINHO := 2353
const GORJETA_SELINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SELINHO)
	comprada = true

static func gorjeta_selinho() -> int:
	return GORJETA_SELINHO if comprada else 0
