class_name PratinhoDoCaldoDoBar
extends RefCounted

## Fatia 3223: pratinho do pão que vem junto com o caldo do tio

const PRECO_PRATINHOCALDO := 8518
const GORJETA_PRATINHOCALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRATINHOCALDO)
	comprada = true

static func gorjeta_pratinhocaldo() -> int:
	return GORJETA_PRATINHOCALDO if comprada else 0
