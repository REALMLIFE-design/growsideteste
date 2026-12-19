class_name TonelDeVinhoDaAdega
extends RefCounted

## Fatia 2140: o tonel de vinho da adega maturava a safra da casa no porão de sempre e cada visita rendia prata

const PRECO_TONELVINHO := 5269
const GORJETA_TONELVINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TONELVINHO)
	comprada = true

static func gorjeta_tonelvinho() -> int:
	return GORJETA_TONELVINHO if comprada else 0
