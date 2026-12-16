class_name TamborilDoSeguro
extends RefCounted

const PRECO_TAMBORIL := 1555
const GORJETA_TAMBORIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMBORIL)
	comprada = true

static func gorjeta_tamboril() -> int:
	return GORJETA_TAMBORIL if comprada else 0
