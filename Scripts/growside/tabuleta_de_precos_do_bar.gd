class_name TabuletaDePrecosDoBar
extends RefCounted

## Fatia 3553: Tabuleta de precos, a tabuleta de precos no bar anotava os precos da roda e evitava discussao na conta.

const PRECO_PRECOS := 9216
const GORJETA_PRECOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRECOS)
	comprada = true

static func gorjeta_precos() -> int:
	return GORJETA_PRECOS if comprada else 0
