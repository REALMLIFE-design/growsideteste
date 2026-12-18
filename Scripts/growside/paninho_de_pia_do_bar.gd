class_name PaninhoDePiaDoBar
extends RefCounted

## Fatia 2653: o paninho de pia do bar pendurado noubo da torneira, sempre molhado e sempre na mao antes do copo

const PRECO_PANINHO := 6808
const GORJETA_PANINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PANINHO)
	comprada = true

static func gorjeta_paninho() -> int:
	return GORJETA_PANINHO if comprada else 0
