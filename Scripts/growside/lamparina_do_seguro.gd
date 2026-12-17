class_name LamparinaDoSeguro
extends RefCounted

const PRECO_LAMPARINA := 2386
const GORJETA_LAMPARINA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LAMPARINA)
	comprada = true

static func gorjeta_seguro() -> int:
	return GORJETA_LAMPARINA if comprada else 0
