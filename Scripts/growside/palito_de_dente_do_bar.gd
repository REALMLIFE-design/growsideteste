class_name PalitoDeDenteDoBar
extends RefCounted

## Fatia 2678: o palito de dente do bar no potinho de vidro, presente de cortesia que virou sinal de mesa servida

const PRECO_PALITO := 6883
const GORJETA_PALITO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PALITO)
	comprada = true

static func gorjeta_palito() -> int:
	return GORJETA_PALITO if comprada else 0
