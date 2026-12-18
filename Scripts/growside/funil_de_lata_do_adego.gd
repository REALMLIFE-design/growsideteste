class_name FunilDeLataDoAdego
extends RefCounted

## Fatia 2785: o funil de lata do adego enchia a garrafinha do vinho da mesa sem derramar pinga e a visita que enchia a garrafinha no funil levava a provinha da torneira e cada visita rendia prata

const PRECO_FUNILLATA := 7204
const GORJETA_FUNILLATA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FUNILLATA)
	comprada = true

static func gorjeta_funillata() -> int:
	return GORJETA_FUNILLATA if comprada else 0
