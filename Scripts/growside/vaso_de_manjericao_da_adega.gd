class_name VasoDeManjericaoDaAdega
extends RefCounted

## Fatia 2335: vaso de manjericao afastava olho gordo e cada visita rendia prata

const PRECO_VASOMANJ := 5854
const GORJETA_VASOMANJ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VASOMANJ)
	comprada = true

static func gorjeta_vasomanj() -> int:
	return GORJETA_VASOMANJ if comprada else 0
