class_name TampaDePanelaDoBar
extends RefCounted

## Fatia 2173: a tampa de panela do bar guardava o calor do caldo na cozinha de sempre e cada visita rendia prata

const PRECO_TAMPAPANELA := 5368
const GORJETA_TAMPAPANELA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPAPANELA)
	comprada = true

static func gorjeta_tampapanela() -> int:
	return GORJETA_TAMPAPANELA if comprada else 0
