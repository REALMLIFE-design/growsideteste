class_name BaldeDasTrocasDaEsquina
extends RefCounted

## Fatia 2224: o balde das trocas da esquina juntou o miudo do dia e cada visita rendia prata

const PRECO_BALDETROC := 5521
const GORJETA_BALDETROC := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALDETROC)
	comprada = true

static func gorjeta_baldetroc() -> int:
	return GORJETA_BALDETROC if comprada else 0
