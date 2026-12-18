class_name PéDeLaranjaDoQuintal
extends RefCounted

## Fatia 1491: o pé de laranja no meio do quintal dava a laranja do suco da manhã e a visita que colhia a laranja no pé levava o saco cheio pra casa da mãe e cada visita rendia prata

const PRECO_pedelaranja := 3322
const GORJETA_pedelaranja := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pedelaranja)
	comprada = true

static func gorjeta_pedelaranja() -> int:
	return GORJETA_pedelaranja if comprada else 0
