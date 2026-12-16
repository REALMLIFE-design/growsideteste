class_name CamboaDoPonto
extends RefCounted

const PRECO_CAMBOA := 1573
const GORJETA_CAMBOA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAMBOA)
	comprada = true

static func gorjeta_camboa() -> int:
	return GORJETA_CAMBOA if comprada else 0
