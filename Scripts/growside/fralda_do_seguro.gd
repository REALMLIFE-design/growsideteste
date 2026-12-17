class_name FraldaDoSeguro
extends RefCounted

const PRECO_FRALDA := 1909
const GORJETA_FRALDA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FRALDA)
	comprada = true

static func gorjeta_fralda() -> int:
	return GORJETA_FRALDA if comprada else 0
