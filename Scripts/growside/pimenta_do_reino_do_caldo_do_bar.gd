class_name PimentaDoReinoDoCaldoDoBar
extends RefCounted

## Fatia 3283: moedinhas de pimenta do reino moída na mão pra o caldo do tio

const PRECO_PIMENTAREINOCALDO := 8698
const GORJETA_PIMENTAREINOCALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PIMENTAREINOCALDO)
	comprada = true

static func gorjeta_pimentareinocaldo() -> int:
	return GORJETA_PIMENTAREINOCALDO if comprada else 0
