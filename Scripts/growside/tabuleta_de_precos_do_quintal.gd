class_name TabuletaDePrecosDoQuintal
extends RefCounted

## Fatia 3563: Tabuleta de precos, a tabuleta de precos no quintal anotava os precos da horta e evitava discussao na feira.

const PRECO_PRECOS := 9226
const GORJETA_PRECOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRECOS)
	comprada = true

static func gorjeta_precos() -> int:
	return GORJETA_PRECOS if comprada else 0
