class_name PapelDeSedaDoPonto
extends RefCounted

## Fatia 2127: o papel de seda embrulhava o bala do ponto com o cuidado de sempre e cada visita rendia prata

const PRECO_PAPSEDA := 5230
const GORJETA_PAPSEDA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PAPSEDA)
	comprada = true

static func gorjeta_papseda() -> int:
	return GORJETA_PAPSEDA if comprada else 0
