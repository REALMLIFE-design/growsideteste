class_name PinguimDaCervejaDoBar
extends RefCounted

## Fatia 2758: o pinguim da cerveja do bar era o colar de esferverde na garrafa e a visita que pedia o colar novo deixava o troco da rodada na mesa e cada visita rendia prata

const PRECO_PINGUIM := 7123
const GORJETA_PINGUIM := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PINGUIM)
	comprada = true

static func gorjeta_pinguim() -> int:
	return GORJETA_PINGUIM if comprada else 0
