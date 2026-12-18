class_name BalancoDaEsquina
extends RefCounted

## Fatia 1754: o balanço da esquina pendurava no galho da árvore do quarteirão e a criança que rodava no balanço da esquina chamava a família toda pra rua e cada visita rendia prata

const PRECO_balanco := 4111
const GORJETA_balanco := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_balanco)
	comprada = true

static func gorjeta_balanco() -> int:
	return GORJETA_balanco if comprada else 0
