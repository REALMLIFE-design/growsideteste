class_name CanecaDeEstanhoDoBar
extends RefCounted

## Fatia 1523: a caneca de estanho do bar passava de mão em mão na mesa do fundo e a visita que bebia da caneca virava compadre do dono e cada visita rendia prata

const PRECO_canecaestanho := 3418
const GORJETA_canecaestanho := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_canecaestanho)
	comprada = true

static func gorjeta_canecaestanho() -> int:
	return GORJETA_canecaestanho if comprada else 0
