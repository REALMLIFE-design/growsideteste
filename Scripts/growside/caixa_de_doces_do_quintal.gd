class_name CaixaDeDocesDoQuintal
extends RefCounted

## Fatia 3426: Caixa de doces, a caixa de doces no quintal guardava o doce da vovo e chamava neto para o lanche.

const PRECO_CAIXADODOCES := 9089
const GORJETA_CAIXADODOCES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXADODOCES)
	comprada = true

static func gorjeta_caixadodoces() -> int:
	return GORJETA_CAIXADODOCES if comprada else 0
