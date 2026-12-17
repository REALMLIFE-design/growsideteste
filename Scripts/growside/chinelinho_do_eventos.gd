class_name ChinelinhoDoEventos
extends RefCounted

const PRECO_CHINELINHO := 2362
const GORJETA_CHINELINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHINELINHO)
	comprada = true

static func gorjeta_chinelinho() -> int:
	return GORJETA_CHINELINHO if comprada else 0
