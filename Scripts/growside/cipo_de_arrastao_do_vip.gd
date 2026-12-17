class_name CipoDeArrastaoDoVip
extends RefCounted

const PRECO_CIPO_DE_ARRASTAO := 2509
const GORJETA_CIPO_DE_ARRASTAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CIPO_DE_ARRASTAO)
	comprada = true

static func gorjeta_vip() -> int:
	return GORJETA_CIPO_DE_ARRASTAO if comprada else 0
