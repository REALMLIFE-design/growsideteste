class_name PipaDeCometaDaEsquina
extends RefCounted

## Fatia 1569: a pipa de cometa da esquina subia no vento da tarde e a visita que soltava a pipa da laje chamava a molecada pra brincar e cada visita rendia prata

const PRECO_cometa := 3556
const GORJETA_cometa := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cometa)
	comprada = true

static func gorjeta_cometa() -> int:
	return GORJETA_cometa if comprada else 0
