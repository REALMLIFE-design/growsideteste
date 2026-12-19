class_name TabuletaDePrecosDoPonto
extends RefCounted

## Fatia 3512: Tabuleta de precos, a tabuleta de precos no ponto anotava os precos da vila e evitava discussao na conta.

const PRECO_PRECOS := 9175
const GORJETA_PRECOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRECOS)
	comprada = true

static func gorjeta_precos() -> int:
	return GORJETA_PRECOS if comprada else 0
