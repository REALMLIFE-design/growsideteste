class_name AlmotoliaDoOleo
extends RefCounted

const PRECO_ALMOTOLIA := 2095
const GORJETA_ALMOTOLIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ALMOTOLIA)
	comprada = true

static func gorjeta_almotolia() -> int:
	return GORJETA_ALMOTOLIA if comprada else 0
