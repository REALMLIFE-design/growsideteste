class_name BecoDaEsquina
extends RefCounted

## Fatia 1839: o beco da esquina encurtava o caminho da escola pela laje do vizinho e a molecada que cortava o beco da esquina gritava o apelido na parede e cada visita rendia prata

const PRECO_beco := 4366
const GORJETA_beco := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_beco)
	comprada = true

static func gorjeta_beco() -> int:
	return GORJETA_beco if comprada else 0
