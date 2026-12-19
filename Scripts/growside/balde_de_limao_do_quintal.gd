class_name BaldeDeLimaoDoQuintal
extends RefCounted

## Fatia 2121: o balde de limao do quintal juntou a colheita do pé com a asa torta de sempre e a visita que apertou o limao do balde de limao do quintal e cada visita rendia prata

const PRECO_BALDLIMAO := 5212
const GORJETA_BALDLIMAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALDLIMAO)
	comprada = true

static func gorjeta_baldlimao() -> int:
	return GORJETA_BALDLIMAO if comprada else 0
