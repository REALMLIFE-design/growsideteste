class_name FornoDePaoDoPonto
extends RefCounted

## Fatia 3537: Forno de pao, o forno de pao no ponto assava o pao da manha e cheirava padaria.

const PRECO_FORNO := 9200
const GORJETA_FORNO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORNO)
	comprada = true

static func gorjeta_forno() -> int:
	return GORJETA_FORNO if comprada else 0
