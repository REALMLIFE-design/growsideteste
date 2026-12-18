class_name BaldeDoPonto
extends RefCounted

## Fatia 2722: o balde do ponto lavava a calçada na virada da tarde e a visita que esperava o chão secar ficava na sombra contando o caso e cada visita rendia prata

const PRECO_BALDE := 7015
const GORJETA_BALDE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALDE)
	comprada = true

static func gorjeta_balde() -> int:
	return GORJETA_BALDE if comprada else 0
