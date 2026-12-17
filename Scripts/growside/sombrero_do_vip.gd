class_name SombreroDoVip
extends RefCounted

const PRECO_SOMBRERO := 1876
const GORJETA_SOMBRERO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SOMBRERO)
	comprada = true

static func gorjeta_sombrero() -> int:
	return GORJETA_SOMBRERO if comprada else 0
