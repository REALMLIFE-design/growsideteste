class_name GuardiaoDoSeguro
extends RefCounted

const PRECO_GUARDIAO := 2176
const GORJETA_GUARDIAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUARDIAO)
	comprada = true

static func gorjeta_guardiao() -> int:
	return GORJETA_GUARDIAO if comprada else 0
