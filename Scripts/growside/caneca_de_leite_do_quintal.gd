class_name CanecaDeLeiteDoQuintal
extends RefCounted

## Fatia 3578: Caneca de Leite do Quintal, A caneca de leite do quintal acompanhava o cha da tarde da dona..

const PRECO_LEITE := 9241
const GORJETA_LEITE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LEITE)
	comprada = true

static func gorjeta_leite() -> int:
	return GORJETA_LEITE if comprada else 0
