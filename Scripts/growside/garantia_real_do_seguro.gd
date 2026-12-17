class_name GarantiaRealDoSeguro
extends RefCounted

const PRECO_GARANTIA_REAL := 2098
const GORJETA_GARANTIA_REAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GARANTIA_REAL)
	comprada = true

static func gorjeta_garantia_real() -> int:
	return GORJETA_GARANTIA_REAL if comprada else 0
