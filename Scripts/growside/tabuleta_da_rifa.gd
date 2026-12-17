class_name TabuletaDaRifa
extends RefCounted

const PRECO_TABULETA := 2149
const GORJETA_TABULETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TABULETA)
	comprada = true

static func gorjeta_tabuleta() -> int:
	return GORJETA_TABULETA if comprada else 0
