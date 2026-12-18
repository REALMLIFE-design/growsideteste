class_name ParadaDeTaxiDaEsquina
extends RefCounted

## Fatia 2194: a parada de taxi da esquina esperava o ponto no poste de sempre e cada visita rendia prata

const PRECO_PARADATAXI := 5431
const GORJETA_PARADATAXI := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PARADATAXI)
	comprada = true

static func gorjeta_paradataxi() -> int:
	return GORJETA_PARADATAXI if comprada else 0
