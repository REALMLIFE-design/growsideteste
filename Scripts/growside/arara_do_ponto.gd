class_name AraraDoPonto
extends RefCounted

## Fatia 1822: a arara do ponto girava a promoção da semana no meio da loja e a visita que garimpava na arara do ponto saía com a peça do fim da pilha e cada visita rendia prata

const PRECO_arara := 4315
const GORJETA_arara := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_arara)
	comprada = true

static func gorjeta_arara() -> int:
	return GORJETA_arara if comprada else 0
