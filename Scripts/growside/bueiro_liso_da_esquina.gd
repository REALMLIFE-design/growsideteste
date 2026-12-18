class_name BueiroLisoDaEsquina
extends RefCounted

## Fatia 1849: o bueiro liso da esquina juntava a água da chuva em poça brilhante e a molecada que pulava o bueiro liso da esquina chegava molhada em casa e cada visita rendia prata

const PRECO_bueiroliso := 4396
const GORJETA_bueiroliso := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bueiroliso)
	comprada = true

static func gorjeta_bueiroliso() -> int:
	return GORJETA_bueiroliso if comprada else 0
