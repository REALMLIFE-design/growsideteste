class_name ColherinhoDoCaldoDoBar
extends RefCounted

## Fatia 3198: colherinho de cafe que prova o caldo antes de servir

const PRECO_COLHERINHOCALDO := 8443
const GORJETA_COLHERINHOCALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COLHERINHOCALDO)
	comprada = true

static func gorjeta_colherinhocaldo() -> int:
	return GORJETA_COLHERINHOCALDO if comprada else 0
