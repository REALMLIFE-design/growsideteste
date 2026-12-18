class_name RedeDePescarDoQuintal
extends RefCounted

## Fatia 2346: rede de pescar secava no varal e cada visita rendia prata

const PRECO_REDEPESC := 5887
const GORJETA_REDEPESC := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_REDEPESC)
	comprada = true

static func gorjeta_redepesc() -> int:
	return GORJETA_REDEPESC if comprada else 0
