class_name PosteDaCalcadaDaEsquina
extends RefCounted

## Fatia 2234: poste da calcada que segurava a luz da esquina e cada visita rendia prata

const PRECO_POSTECALC := 5551
const GORJETA_POSTECALC := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_POSTECALC)
	comprada = true

static func gorjeta_postecalc() -> int:
	return GORJETA_POSTECALC if comprada else 0
