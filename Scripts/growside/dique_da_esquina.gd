class_name DiqueDaEsquina
extends RefCounted

## Fatia 1819: o dique da esquina juntava água da chuva no cantinho da rua e a molecada que soltava o barquinho no dique da esquina fazia regata de rua e cada visita rendia prata

const PRECO_dique := 4306
const GORJETA_dique := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_dique)
	comprada = true

static func gorjeta_dique() -> int:
	return GORJETA_dique if comprada else 0
