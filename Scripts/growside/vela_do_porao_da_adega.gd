class_name VelaDoPoraoDaAdega
extends RefCounted

## Fatia 2080: a vela do porao da adega iluminou a descida da escada com a chama trêmula de sempre e o fregues que desceu atrás da vela do porao da adega e cada visita rendia prata

const PRECO_VELAPORAO := 5089
const GORJETA_VELAPORAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VELAPORAO)
	comprada = true

static func gorjeta_velaporao() -> int:
	return GORJETA_VELAPORAO if comprada else 0
