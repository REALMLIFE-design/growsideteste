class_name RaladorDoPonto
extends RefCounted

const PRECO_RALADOR := 2155
const GORJETA_RALADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RALADOR)
	comprada = true

static func gorjeta_ralador() -> int:
	return GORJETA_RALADOR if comprada else 0
