class_name CanelinhaDoCaldoDoBar
extends RefCounted

## Fatia 3208: pauzinho de canela que da o cheirinho no caldo do tio

const PRECO_CANELINHACALDO := 8473
const GORJETA_CANELINHACALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANELINHACALDO)
	comprada = true

static func gorjeta_canelinhacaldo() -> int:
	return GORJETA_CANELINHACALDO if comprada else 0
