class_name PesinhoDaFilaDoOnibusDaEsquina
extends RefCounted

## Fatia 2849: o pesinho da fila do onibus da esquina guardava o lugar da dona da feira com a sacola e a visita que guardava o pesinho da fila do onibus avisava quando o busao virava a esquina e cada visita rendia prata

const PRECO_PESINHONIBUS := 7396
const GORJETA_PESINHONIBUS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PESINHONIBUS)
	comprada = true

static func gorjeta_pesinhonibus() -> int:
	return GORJETA_PESINHONIBUS if comprada else 0
