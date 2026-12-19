class_name BalaioDoQuintal
extends RefCounted

## Fatia 1526: o balaio de palha do quintal guardava a colheita da roça e a visita que via o balaio cheio levava a receita da vovó e cada visita rendia prata

const PRECO_balaio := 3427
const GORJETA_balaio := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_balaio)
	comprada = true

static func gorjeta_balaio() -> int:
	return GORJETA_balaio if comprada else 0
