class_name PoleiroDaSorte
extends RefCounted

const PRECO_POLEIRO := 1795
const GORJETA_POLEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_POLEIRO)
	comprada = true

static func gorjeta_poleiro() -> int:
	return GORJETA_POLEIRO if comprada else 0
