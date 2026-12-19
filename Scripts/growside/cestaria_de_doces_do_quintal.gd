class_name CestariaDeDocesDoQuintal
extends RefCounted

## Fatia 3516: Cestaria de doces, a cestaria de doces no quintal guardava o docinho da vovo e chamava neto para o lanche.

const PRECO_DOCES := 9179
const GORJETA_DOCES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_DOCES)
	comprada = true

static func gorjeta_doces() -> int:
	return GORJETA_DOCES if comprada else 0
