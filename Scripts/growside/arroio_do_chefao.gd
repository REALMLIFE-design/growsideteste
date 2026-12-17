class_name ArroioDoChefao
extends RefCounted

const PRECO_ARROIO := 1768
const GORJETA_ARROIO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ARROIO)
	comprada = true

static func gorjeta_arroio() -> int:
	return GORJETA_ARROIO if comprada else 0