class_name LeiteiraDoQuintal
extends RefCounted

## Fatia 3668: Leiteira do Quintal, A leiteira do quintal guardava o leite fresco para o cha da dona..

const PRECO_LEITE := 9331
const GORJETA_LEITE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LEITE)
	comprada = true

static func gorjeta_leite() -> int:
	return GORJETA_LEITE if comprada else 0
