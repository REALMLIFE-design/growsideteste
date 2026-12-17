class_name TarroDoOleo
extends RefCounted

const PRECO_TARRO := 1789
const GORJETA_TARRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TARRO)
	comprada = true

static func gorjeta_tarro() -> int:
	return GORJETA_TARRO if comprada else 0
