class_name PeneiraDaAdega
extends RefCounted

## Fatia 2285: peneira da adega que coava o cafe da tarde e cada visita rendia prata

const PRECO_PENEIRA := 5704
const GORJETA_PENEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PENEIRA)
	comprada = true

static func gorjeta_peneira() -> int:
	return GORJETA_PENEIRA if comprada else 0
