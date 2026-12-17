class_name BagaceiraDoOleo
extends RefCounted

const PRECO_BAGACEIRA := 1945
const GORJETA_BAGACEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BAGACEIRA)
	comprada = true

static func gorjeta_bagaceira() -> int:
	return GORJETA_BAGACEIRA if comprada else 0
