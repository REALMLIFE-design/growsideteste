class_name CumbucasDaRifa
extends RefCounted

const PRECO_CUMBUCAS := 2398
const GORJETA_CUMBUCAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CUMBUCAS)
	comprada = true

static func gorjeta_rifa() -> int:
	return GORJETA_CUMBUCAS if comprada else 0
