class_name TrigalDoSeguro
extends RefCounted

const PRECO_TRIGAL := 1633
const GORJETA_TRIGAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TRIGAL)
	comprada = true

static func gorjeta_trigal() -> int:
	return GORJETA_TRIGAL if comprada else 0
