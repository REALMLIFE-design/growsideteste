class_name CordaDaEsquina
extends RefCounted

## Fatia 1784: a corda da esquina girava na calçada na hora do recreio e a criança que saltava a corda da esquina juntava a molecada toda e cada visita rendia prata

const PRECO_corda := 4201
const GORJETA_corda := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_corda)
	comprada = true

static func gorjeta_corda() -> int:
	return GORJETA_corda if comprada else 0
