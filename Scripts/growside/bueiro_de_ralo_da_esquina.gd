class_name BueiroDeRaloDaEsquina
extends RefCounted

## Fatia 2164: o bueiro de ralo da esquina sumia com a poça na sarjeta de sempre e cada visita rendia prata

const PRECO_BUEIRORALO := 5341
const GORJETA_BUEIRORALO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BUEIRORALO)
	comprada = true

static func gorjeta_bueiroralo() -> int:
	return GORJETA_BUEIRORALO if comprada else 0
