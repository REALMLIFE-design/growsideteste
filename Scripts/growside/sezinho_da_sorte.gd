class_name SezinhoDaSorte
extends RefCounted

const PRECO_SEZINHO := 2101
const GORJETA_SEZINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SEZINHO)
	comprada = true

static func gorjeta_sezinho() -> int:
	return GORJETA_SEZINHO if comprada else 0
