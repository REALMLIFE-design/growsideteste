class_name PlacaDeRuaDaEsquina
extends RefCounted

## Fatia 1434: a placa de rua na esquina virava ponto de encontro da vila e a visita que dizia te espero na placa chegava sempre na hora do sol e cada visita rendia prata

const PRECO_placarua := 3151
const GORJETA_placarua := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_placarua)
	comprada = true

static func gorjeta_placarua() -> int:
	return GORJETA_placarua if comprada else 0
