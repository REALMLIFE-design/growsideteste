class_name LampiaoDaPlaca
extends RefCounted

const PRECO_LAMPIAO := 2536
const GORJETA_LAMPIAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LAMPIAO)
	comprada = true

static func gorjeta_placa() -> int:
	return GORJETA_LAMPIAO if comprada else 0
