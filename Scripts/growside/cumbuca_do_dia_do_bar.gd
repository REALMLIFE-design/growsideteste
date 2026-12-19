class_name CumbucaDoDiaDoBar
extends RefCounted

## Fatia 3158: a cumbuca do dia do bar de madeira cheirosa anunciava a sopa do dia na ponta do balcao e a visita que pegou a cumbuca do dia provou o prato antes de pedir a dose e cada visita rendia prata

const PRECO_CUMBUCADIA := 8323
const GORJETA_CUMBUCADIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CUMBUCADIA)
	comprada = true

static func gorjeta_cumbucadia() -> int:
	return GORJETA_CUMBUCADIA if comprada else 0
