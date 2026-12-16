class_name JangadaDoQuintal
extends RefCounted

const PRECO_JANGADA := 1576
const GORJETA_JANGADA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JANGADA)
	comprada = true

static func gorjeta_jangada() -> int:
	return GORJETA_JANGADA if comprada else 0
