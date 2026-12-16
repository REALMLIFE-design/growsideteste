class_name CasernaDoChefao
extends RefCounted

const PRECO_CASERNA := 1648
const GORJETA_CASERNA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CASERNA)
	comprada = true

static func gorjeta_caserna() -> int:
	return GORJETA_CASERNA if comprada else 0
