class_name BaconDoCaldoDoBar
extends RefCounted

## Fatia 3313: Bacon frito em cubo que coroa o caldo do bar, gordura boa que flutua e dá cheiro de fome.

const PRECO_BACONCALDO := 8788
const GORJETA_BACONCALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BACONCALDO)
	comprada = true

static func gorjeta_baconcaldo() -> int:
	return GORJETA_BACONCALDO if comprada else 0
