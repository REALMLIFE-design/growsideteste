class_name GravetoDaPlaca
extends RefCounted

const PRECO_GRAVETO := 1549
const GORJETA_GRAVETO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GRAVETO)
	comprada = true

static func gorjeta_graveto() -> int:
	return GORJETA_GRAVETO if comprada else 0
