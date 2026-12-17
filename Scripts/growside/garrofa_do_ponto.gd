class_name GarrofaDoPonto
extends RefCounted

const PRECO_GARROFA := 2263
const GORJETA_GARROFA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GARROFA)
	comprada = true

static func gorjeta_garrofa() -> int:
	return GORJETA_GARROFA if comprada else 0
