class_name BicicletaDoSorveteiroDaEsquina
extends RefCounted

## Fatia 1929: a bicicleta do sorveteiro da esquina chegava tocando o sino na porta gelada da tarde e a molecada que perseguia a bicicleta do sorveteiro da esquina corria com a moeda no punho e cada visita rendia prata

const PRECO_sorveteiro := 4636
const GORJETA_sorveteiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_sorveteiro)
	comprada = true

static func gorjeta_sorveteiro() -> int:
	return GORJETA_sorveteiro if comprada else 0
