class_name CordaDaMangaDaEsquina
extends RefCounted

## Fatia 3024: a corda da manga da esquina pendurada no prego da banca amarrava o peso da duzia e a visita que segurou a corda da manga embalou a feira na hora do movimento e cada visita rendia prata

const PRECO_CORDAMANGA := 7921
const GORJETA_CORDAMANGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CORDAMANGA)
	comprada = true

static func gorjeta_cordamanga() -> int:
	return GORJETA_CORDAMANGA if comprada else 0
