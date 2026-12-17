class_name LousaoDaPlaca
extends RefCounted

const PRECO_LOUSAO := 2020
const GORJETA_LOUSAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LOUSAO)
	comprada = true

static func gorjeta_lousao() -> int:
	return GORJETA_LOUSAO if comprada else 0
