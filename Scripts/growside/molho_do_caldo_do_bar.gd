class_name MolhoDoCaldoDoBar
extends RefCounted

## Fatia 3218: pimentinha em molho que acompanha o caldo do tio no pires

const PRECO_MOLHOCALDO := 8503
const GORJETA_MOLHOCALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOLHOCALDO)
	comprada = true

static func gorjeta_molhocaldo() -> int:
	return GORJETA_MOLHOCALDO if comprada else 0
