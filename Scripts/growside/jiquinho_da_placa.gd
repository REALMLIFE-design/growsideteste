class_name JiquinhoDaPlaca
extends RefCounted

const PRECO_JIQUINHO := 2380
const GORJETA_JIQUINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JIQUINHO)
	comprada = true

static func gorjeta_placa() -> int:
	return GORJETA_JIQUINHO if comprada else 0
