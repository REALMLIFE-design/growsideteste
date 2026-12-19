class_name PaninhoDaBancadaDoBar
extends RefCounted

## Fatia 2753: o paninho da bancada do bar enxugava o balcão de cedro de manha cedo e a visita que chegava na hora do polvilho levava o primeiro gole do dia e cada visita rendia prata

const PRECO_PANINHO := 7108
const GORJETA_PANINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PANINHO)
	comprada = true

static func gorjeta_paninho() -> int:
	return GORJETA_PANINHO if comprada else 0
