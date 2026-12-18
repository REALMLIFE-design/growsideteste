class_name CanelaDoCaldoDoBar
extends RefCounted

## Fatia 3333: Pau de canela no caldo do bar do fim de semana, doce escondido que ninguem sabe de onde vem.

const PRECO_CANELACALDO := 8848
const GORJETA_CANELACALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANELACALDO)
	comprada = true

static func gorjeta_canelacaldo() -> int:
	return GORJETA_CANELACALDO if comprada else 0
