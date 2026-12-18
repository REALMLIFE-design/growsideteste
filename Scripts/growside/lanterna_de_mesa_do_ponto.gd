class_name LanternaDeMesaDoPonto
extends RefCounted

## Fatia 2317: lanterna de mesa iluminava o cardapio e cada visita rendia prata

const PRECO_LANTLANTE := 5800
const GORJETA_LANTLANTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LANTLANTE)
	comprada = true

static func gorjeta_lanterna() -> int:
	return GORJETA_LANTLANTE if comprada else 0
