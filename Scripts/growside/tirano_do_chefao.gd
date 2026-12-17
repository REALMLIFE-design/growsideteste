class_name TiranoDoChefao
extends RefCounted

const PRECO_TIRANO := 2191
const GORJETA_TIRANO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TIRANO)
	comprada = true

static func gorjeta_tirano() -> int:
	return GORJETA_TIRANO if comprada else 0
