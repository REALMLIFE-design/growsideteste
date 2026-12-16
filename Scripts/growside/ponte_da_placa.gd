class_name PonteDaPlaca
extends RefCounted

const PRECO_PONTE := 1588
const GORJETA_PONTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PONTE)
	comprada = true

static func gorjeta_ponte() -> int:
	return GORJETA_PONTE if comprada else 0
