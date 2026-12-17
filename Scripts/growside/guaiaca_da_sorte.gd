class_name GuaiacaDaSorte
extends RefCounted

const PRECO_GUAIACA := 1597
const GORJETA_GUAIACA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUAIACA)
	comprada = true

static func gorjeta_guaiaca() -> int:
	return GORJETA_GUAIACA if comprada else 0
