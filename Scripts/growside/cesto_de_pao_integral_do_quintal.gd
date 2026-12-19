class_name CestoDePaoIntegralDoQuintal
extends RefCounted

## Fatia 3462: Cesto de pao integral, o cesto de pao integral no quintal guardava o pao de grao e enchia a mesa da casa.

const PRECO_INTEGRAL := 9125
const GORJETA_INTEGRAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_INTEGRAL)
	comprada = true

static func gorjeta_integral() -> int:
	return GORJETA_INTEGRAL if comprada else 0
