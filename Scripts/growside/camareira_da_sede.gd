class_name CamareiraDaSede
extends RefCounted

const PRECO_CAMAREIRA := 1699
const GORJETA_CAMAREIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAMAREIRA)
	comprada = true

static func gorjeta_camareira() -> int:
	return GORJETA_CAMAREIRA if comprada else 0
