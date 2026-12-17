class_name GarfoDoPonto
extends RefCounted

const PRECO_GARFO := 2194
const GORJETA_GARFO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GARFO)
	comprada = true

static func gorjeta_garfo() -> int:
	return GORJETA_GARFO if comprada else 0
