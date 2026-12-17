class_name GaiolinhaDaRifa
extends RefCounted

const PRECO_GAIOLINHA := 2227
const GORJETA_GAIOLINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GAIOLINHA)
	comprada = true

static func gorjeta_gaiolinha() -> int:
	return GORJETA_GAIOLINHA if comprada else 0
