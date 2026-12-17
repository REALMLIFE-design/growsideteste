class_name TonelicaDaPlaca
extends RefCounted

const PRECO_TONELICA := 1708
const GORJETA_TONELICA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TONELICA)
	comprada = true

static func gorjeta_tonelica() -> int:
	return GORJETA_TONELICA if comprada else 0
