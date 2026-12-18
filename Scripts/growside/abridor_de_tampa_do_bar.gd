class_name AbridorDeTampaDoBar
extends RefCounted

## Fatia 2093: o abridor de tampa do bar soltou o plop da garrafa com o imã furado de sempre e o fregues que pediu o abridor de tampa do bar na mesa e cada visita rendia prata

const PRECO_ABRIDORTAMPA := 5128
const GORJETA_ABRIDORTAMPA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ABRIDORTAMPA)
	comprada = true

static func gorjeta_abridortampa() -> int:
	return GORJETA_ABRIDORTAMPA if comprada else 0
