class_name PaoDoCaldoDoBar
extends RefCounted

## Fatia 3348: Pao amanhecido raspado no fundo do caldo do bar, farinha que engrossa e ninguem reclama.

const PRECO_PAOCALDO := 8893
const GORJETA_PAOCALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PAOCALDO)
	comprada = true

static func gorjeta_paocaldo() -> int:
	return GORJETA_PAOCALDO if comprada else 0
