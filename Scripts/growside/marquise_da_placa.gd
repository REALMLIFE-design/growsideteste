class_name MarquiseDaPlaca
extends RefCounted

const PRECO_MARQUISE := 2170
const GORJETA_MARQUISE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MARQUISE)
	comprada = true

static func gorjeta_marquise() -> int:
	return GORJETA_MARQUISE if comprada else 0
