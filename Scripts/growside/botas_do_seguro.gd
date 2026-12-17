class_name BotasDoSeguro
extends RefCounted

const PRECO_BOTAS := 1870
const GORJETA_BOTAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BOTAS)
	comprada = true

static func gorjeta_botas() -> int:
	return GORJETA_BOTAS if comprada else 0
