class_name TaxiDaEsquina
extends RefCounted

## Fatia 1739: o táxi da esquina esperava a corrida da madrugada no posto do quarteirão e a visita que pegava o táxi da esquina chegava em casa sem medo e cada visita rendia prata

const PRECO_taxi := 4066
const GORJETA_taxi := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_taxi)
	comprada = true

static func gorjeta_taxi() -> int:
	return GORJETA_taxi if comprada else 0
