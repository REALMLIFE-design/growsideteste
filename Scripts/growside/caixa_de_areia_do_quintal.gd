class_name CaixaDeAreiaDoQuintal
extends RefCounted

## Fatia 1941: a caixa de areia do quintal guardava o castelo da tarde sob o lençol da chuva e a molecada que cavava na caixa de areia do quintal achava o tesouro da moeda antiga e cada visita rendia prata

const PRECO_caixaareia := 4672
const GORJETA_caixaareia := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_caixaareia)
	comprada = true

static func gorjeta_caixaareia() -> int:
	return GORJETA_caixaareia if comprada else 0
