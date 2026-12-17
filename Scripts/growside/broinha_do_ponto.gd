class_name BroinhaDoPonto
extends RefCounted

const PRECO_BROINHA := 2482
const GORJETA_BROINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BROINHA)
	comprada = true

static func gorjeta_ponto() -> int:
	return GORJETA_BROINHA if comprada else 0
