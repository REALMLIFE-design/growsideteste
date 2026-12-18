class_name MuroPintadoDaEsquina
extends RefCounted

## Fatia 2019: o muro pintado da esquina ganhou um grafite novo no domingo com as latas espalhadas de sempre e a molecada que desenhou no muro pintado da esquina e cada visita rendia prata

const PRECO_MUROPINTADO := 4906
const GORJETA_MUROPINTADO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MUROPINTADO)
	comprada = true

static func gorjeta_muropintado() -> int:
	return GORJETA_MUROPINTADO if comprada else 0
