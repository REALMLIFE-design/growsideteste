class_name GuardaSolDoBar
extends RefCounted

## Fatia 1733: o guarda-sol do bar sombreava a mesa da calçada no calor da tarde e o fregues que ocupava o guarda-sol do bar virava cliente da sombra e cada visita rendia prata

const PRECO_guardasol := 4048
const GORJETA_guardasol := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_guardasol)
	comprada = true

static func gorjeta_guardasol() -> int:
	return GORJETA_guardasol if comprada else 0
