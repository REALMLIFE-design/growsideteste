class_name RezadeiraDoSeguro
extends RefCounted

const PRECO_REZADEIRA := 1714
const GORJETA_REZADEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_REZADEIRA)
	comprada = true

static func gorjeta_rezadeira() -> int:
	return GORJETA_REZADEIRA if comprada else 0
