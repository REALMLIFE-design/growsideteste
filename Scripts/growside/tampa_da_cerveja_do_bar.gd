class_name TampaDaCervejaDoBar
extends RefCounted

## Fatia 2798: a tampa da cerveja do bar juntava no pote do balcão pra trocar por brinde e a visita que jogava a tampa no pote ouvia o tilintar da colecao e cada visita rendia prata

const PRECO_TAMPACERVEJA := 7243
const GORJETA_TAMPACERVEJA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPACERVEJA)
	comprada = true

static func gorjeta_tampacerveja() -> int:
	return GORJETA_TAMPACERVEJA if comprada else 0
