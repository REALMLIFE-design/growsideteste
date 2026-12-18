class_name EspelhoDaPortaDoPonto
extends RefCounted

## Fatia 2272: espelho da porta que vigiava a rua e cada visita rendia prata

const PRECO_ESPPORTA := 5665
const GORJETA_ESPPORTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESPPORTA)
	comprada = true

static func gorjeta_espporta() -> int:
	return GORJETA_ESPPORTA if comprada else 0
