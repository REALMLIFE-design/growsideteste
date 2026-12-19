class_name PipeDeCachacaDoBar
extends RefCounted

## Fatia 2148: o pipe de cachaça do bar servia o gole da casa na prateleira de sempre e cada visita rendia prata

const PRECO_PIPECACH := 5293
const GORJETA_PIPECACH := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PIPECACH)
	comprada = true

static func gorjeta_pipecach() -> int:
	return GORJETA_PIPECACH if comprada else 0
