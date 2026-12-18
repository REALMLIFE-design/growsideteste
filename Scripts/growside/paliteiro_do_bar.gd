class_name PaliteiroDoBar
extends RefCounted

## Fatia 1553: o paliteiro de madeira do bar fechava o almoço da turma e a visita que pegava o palito começava a conversa da tarde e cada visita rendia prata

const PRECO_paliteiro := 3508
const GORJETA_paliteiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_paliteiro)
	comprada = true

static func gorjeta_paliteiro() -> int:
	return GORJETA_paliteiro if comprada else 0
