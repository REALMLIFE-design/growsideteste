class_name ZangaoDoPonto
extends RefCounted

const PRECO_ZANGAO := 1651
const GORJETA_ZANGAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ZANGAO)
	comprada = true

static func gorjeta_zangao() -> int:
	return GORJETA_ZANGAO if comprada else 0
