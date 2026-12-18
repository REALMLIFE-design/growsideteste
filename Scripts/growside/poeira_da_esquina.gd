class_name PoeiraDaEsquina
extends RefCounted

## Fatia 2014: a poeira da esquina levantou no rodar da bola com o rastro do time da rua e a molecada que jogou na poeira da esquina marcou o gol do empate no fim e cada visita rendia prata

const PRECO_POEIRA := 4891
const GORJETA_POEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_POEIRA)
	comprada = true

static func gorjeta_poeira() -> int:
	return GORJETA_POEIRA if comprada else 0
