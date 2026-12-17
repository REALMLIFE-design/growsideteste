class_name VarginhaDaPlaca
extends RefCounted

const PRECO_VARGINHA := 2419
const GORJETA_VARGINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VARGINHA)
	comprada = true

static func gorjeta_placa() -> int:
	return GORJETA_VARGINHA if comprada else 0
