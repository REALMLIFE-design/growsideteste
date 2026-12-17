class_name BalaizinhaDaPlaca
extends RefCounted

const PRECO_BALAIZINHA := 2497
const GORJETA_BALAIZINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALAIZINHA)
	comprada = true

static func gorjeta_placa() -> int:
	return GORJETA_BALAIZINHA if comprada else 0
