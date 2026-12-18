class_name PimentaDoCaldoDoBar
extends RefCounted

## Fatia 3388: A pimentinha de garrafa no balcao, que doi bonito e deixa o caldo do bar com fama de bravo.

const PRECO_PIMENTACALDO := 9013
const GORJETA_PIMENTACALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PIMENTACALDO)
	comprada = true

static func gorjeta_pimentacaldo() -> int:
	return GORJETA_PIMENTACALDO if comprada else 0
