class_name PonchoDoSeguro
extends RefCounted

const PRECO_PONCHO := 1792
const GORJETA_PONCHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PONCHO)
	comprada = true

static func gorjeta_poncho() -> int:
	return GORJETA_PONCHO if comprada else 0
