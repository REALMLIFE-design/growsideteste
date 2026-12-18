class_name LataDeOleoDoBar
extends RefCounted

## Fatia 2153: a lata de óleo do bar temperava a fritura do petisco na cozinha de sempre e cada visita rendia prata

const PRECO_LATAOLEO := 5308
const GORJETA_LATAOLEO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LATAOLEO)
	comprada = true

static func gorjeta_lataoleo() -> int:
	return GORJETA_LATAOLEO if comprada else 0
