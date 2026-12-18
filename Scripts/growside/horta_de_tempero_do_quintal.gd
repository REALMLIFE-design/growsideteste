class_name HortaDeTemperoDoQuintal
extends RefCounted

## Fatia 1536: a horta de tempero do quintal cedia o coentro da moqueca e a visita que pedia o tempero saía com o maço amarrado de palha e cada visita rendia prata

const PRECO_hortatempero := 3457
const GORJETA_hortatempero := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_hortatempero)
	comprada = true

static func gorjeta_hortatempero() -> int:
	return GORJETA_hortatempero if comprada else 0
