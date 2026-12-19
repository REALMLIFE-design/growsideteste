class_name BocaDoMetroDaEsquina
extends RefCounted

## Fatia 2399: Boca do metro soltando vento na esquina e cada visita rendia prata

const PRECO_bocametro := 6046
const GORJETA_bocametro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bocametro)
	comprada = true

static func gorjeta_bocametro() -> int:
	return GORJETA_bocametro if comprada else 0
