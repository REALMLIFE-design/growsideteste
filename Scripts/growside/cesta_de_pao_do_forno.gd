class_name CestaDePaoDoForno
extends RefCounted

## Fatia 3441: Cesta de pao, a cesta de pao do forno guardava o pao quente e chamava fila na padaria.

const PRECO_FORNOPAO := 9104
const GORJETA_FORNOPAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORNOPAO)
	comprada = true

static func gorjeta_fornopao() -> int:
	return GORJETA_FORNOPAO if comprada else 0
