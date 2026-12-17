class_name ArgolaDoPonto
extends RefCounted

const PRECO_ARGOLA := 1732
const GORJETA_ARGOLA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ARGOLA)
	comprada = true

static func gorjeta_argola() -> int:
	return GORJETA_ARGOLA if comprada else 0
