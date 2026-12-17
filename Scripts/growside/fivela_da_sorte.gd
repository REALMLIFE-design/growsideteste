class_name FivelaDaSorte
extends RefCounted

const PRECO_FIVELA := 1636
const GORJETA_FIVELA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FIVELA)
	comprada = true

static func gorjeta_fivela() -> int:
	return GORJETA_FIVELA if comprada else 0
