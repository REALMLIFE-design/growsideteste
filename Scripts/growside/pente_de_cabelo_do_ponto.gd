class_name PenteDeCabeloDoPonto
extends RefCounted

## Fatia 2152: o pente de cabelo do ponto ajeitava o fringe do freguês no espelho de sempre e cada visita rendia prata

const PRECO_PENTECAB := 5305
const GORJETA_PENTECAB := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PENTECAB)
	comprada = true

static func gorjeta_pentecab() -> int:
	return GORJETA_PENTECAB if comprada else 0
