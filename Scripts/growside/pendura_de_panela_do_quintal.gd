class_name PenduraDePanelaDoQuintal
extends RefCounted

## Fatia 2276: pendura de panela reluzindo ao sol e cada visita rendia prata

const PRECO_PENDURAPANELA := 5677
const GORJETA_PENDURAPANELA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PENDURAPANELA)
	comprada = true

static func gorjeta_pendurapanela() -> int:
	return GORJETA_PENDURAPANELA if comprada else 0
