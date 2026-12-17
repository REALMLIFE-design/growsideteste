class_name GalinhoDaRifa
extends RefCounted

const PRECO_GALINHO := 2365
const GORJETA_GALINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GALINHO)
	comprada = true

static func gorjeta_galinho() -> int:
	return GORJETA_GALINHO if comprada else 0
