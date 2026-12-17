class_name OuriqueDoQuintal
extends RefCounted

const PRECO_OURIQUE := 2446
const GORJETA_OURIQUE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_OURIQUE)
	comprada = true

static func gorjeta_quintal() -> int:
	return GORJETA_OURIQUE if comprada else 0
