class_name BroaDoPonto
extends RefCounted

const PRECO_BROA := 2080
const GORJETA_BROA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BROA)
	comprada = true

static func gorjeta_broa() -> int:
	return GORJETA_BROA if comprada else 0
