class_name TabuletaDePrecosDoAdega
extends RefCounted

## Fatia 3542: Tabuleta de precos, a tabuleta de precos na adega anotava os precos da roda e evitava discussao na conta.

const PRECO_PRECOS := 9205
const GORJETA_PRECOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRECOS)
	comprada = true

static func gorjeta_precos() -> int:
	return GORJETA_PRECOS if comprada else 0
