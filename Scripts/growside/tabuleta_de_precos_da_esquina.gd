class_name TabuletaDePrecosDaEsquina
extends RefCounted

## Fatia 3532: Tabuleta de precos, a tabuleta de precos na esquina anotava os precos da banca e evitava discussao.

const PRECO_PRECOS := 9195
const GORJETA_PRECOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRECOS)
	comprada = true

static func gorjeta_precos() -> int:
	return GORJETA_PRECOS if comprada else 0
