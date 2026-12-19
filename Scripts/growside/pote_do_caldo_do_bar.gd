class_name PoteDoCaldoDoBar
extends RefCounted

## Fatia 3188: pote de vidro onde o caldo do tio descansa entre as rodadas

const PRECO_POTECALDO := 8413
const GORJETA_POTECALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_POTECALDO)
	comprada = true

static func gorjeta_potecaldo() -> int:
	return GORJETA_POTECALDO if comprada else 0
