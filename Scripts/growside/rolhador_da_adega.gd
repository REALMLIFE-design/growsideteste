class_name RolhadorDaAdega
extends RefCounted

const PRECO_ROLHADOR := 2128
const GORJETA_ROLHADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ROLHADOR)
	comprada = true

static func gorjeta_rolhador() -> int:
	return GORJETA_ROLHADOR if comprada else 0
