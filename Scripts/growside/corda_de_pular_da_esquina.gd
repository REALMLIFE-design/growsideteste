class_name CordaDePularDaEsquina
extends RefCounted

## Fatia 1969: a corda de pular da esquina rodava no ritmo do contar da turma no meio da calada e a molecada que saltava a corda de pular da esquina disputava quem errava primeiro e cada visita rendia prata

const PRECO_CORDAPULAR := 4756
const GORJETA_CORDAPULAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CORDAPULAR)
	comprada = true

static func gorjeta_cordapular() -> int:
	return GORJETA_CORDAPULAR if comprada else 0
