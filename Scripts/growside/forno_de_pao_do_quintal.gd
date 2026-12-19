class_name FornoDePaoDoQuintal
extends RefCounted

## Fatia 3527: Forno de pao, o forno de pao no quintal assava o pao da manha e cheirava padaria.

const PRECO_FORNO := 9190
const GORJETA_FORNO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORNO)
	comprada = true

static func gorjeta_forno() -> int:
	return GORJETA_FORNO if comprada else 0
