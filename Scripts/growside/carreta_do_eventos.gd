class_name CarretaDoEventos
extends RefCounted

const PRECO_CARRETA := 1879
const GORJETA_CARRETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CARRETA)
	comprada = true

static func gorjeta_carreta() -> int:
	return GORJETA_CARRETA if comprada else 0
