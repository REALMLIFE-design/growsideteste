class_name CassinoDoChefao
extends RefCounted

const PRECO_CASSINO := 1885
const GORJETA_CASSINO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CASSINO)
	comprada = true

static func gorjeta_cassino() -> int:
	return GORJETA_CASSINO if comprada else 0
