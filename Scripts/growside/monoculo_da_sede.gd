class_name MonoculoDaSede
extends RefCounted

const PRECO_MONOCULO := 1540
const GORJETA_MONOCULO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MONOCULO)
	comprada = true

static func gorjeta_monoculo() -> int:
	return GORJETA_MONOCULO if comprada else 0
