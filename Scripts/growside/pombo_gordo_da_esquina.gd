class_name PomboGordoDaEsquina
extends RefCounted

## Fatia 1909: o pombo gordo da esquina dominava o fio da luz da rua e a molecada que alimentava o pombo gordo da esquina disputava o milho no meio-fio e cada visita rendia prata

const PRECO_pombogordo := 4576
const GORJETA_pombogordo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pombogordo)
	comprada = true

static func gorjeta_pombogordo() -> int:
	return GORJETA_pombogordo if comprada else 0
