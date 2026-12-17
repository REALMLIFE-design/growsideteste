class_name ZabumbaDoEventos
extends RefCounted

const PRECO_ZABUMBA := 2224
const GORJETA_ZABUMBA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ZABUMBA)
	comprada = true

static func gorjeta_zabumba() -> int:
	return GORJETA_ZABUMBA if comprada else 0
