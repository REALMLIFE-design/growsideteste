class_name XeretaDoChefao
extends RefCounted

const PRECO_XERETA := 1609
const GORJETA_XERETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_XERETA)
	comprada = true

static func gorjeta_xereta() -> int:
	return GORJETA_XERETA if comprada else 0
