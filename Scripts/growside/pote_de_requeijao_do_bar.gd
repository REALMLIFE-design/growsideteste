class_name PoteDeRequeijaoDoBar
extends RefCounted

## Fatia 3422: Pote de requeijão, o pote de requeijao no bar espalmava no pao fresco e fecho o lanche da roda.

const PRECO_POTEREQUEIJAO := 9085
const GORJETA_POTEREQUEIJAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_POTEREQUEIJAO)
	comprada = true

static func gorjeta_poterequeijao() -> int:
	return GORJETA_POTEREQUEIJAO if comprada else 0
