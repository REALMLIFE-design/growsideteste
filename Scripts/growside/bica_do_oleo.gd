class_name BicaDoOleo
extends RefCounted

const PRECO_BICA := 1984
const GORJETA_BICA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BICA)
	comprada = true

static func gorjeta_bica() -> int:
	return GORJETA_BICA if comprada else 0
