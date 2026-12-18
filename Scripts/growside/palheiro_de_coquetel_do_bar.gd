class_name PalheiroDeCoquetelDoBar
extends RefCounted

## Fatia 2123: o palheiro de coquetel do bar decorou o drink da festa com a ponta colorida de sempre e o fregues que tirou o palheiro de coquetel do bar do copo e cada visita rendia prata

const PRECO_PALCOQ := 5218
const GORJETA_PALCOQ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PALCOQ)
	comprada = true

static func gorjeta_palcoq() -> int:
	return GORJETA_PALCOQ if comprada else 0
