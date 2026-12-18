class_name DominoDaEsquina
extends RefCounted

## Fatia 1769: o dominó da esquina batia na mesa da praça toda tarde e a turma que jogava o dominó da esquina juntava plateia na calçada e cada visita rendia prata

const PRECO_domino := 4156
const GORJETA_domino := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_domino)
	comprada = true

static func gorjeta_domino() -> int:
	return GORJETA_domino if comprada else 0
