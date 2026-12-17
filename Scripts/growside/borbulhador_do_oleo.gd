class_name BorbulhadorDoOleo
extends RefCounted

const PRECO_BORBULHADOR := 2272
const GORJETA_BORBULHADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BORBULHADOR)
	comprada = true

static func gorjeta_borbulhador() -> int:
	return GORJETA_BORBULHADOR if comprada else 0
