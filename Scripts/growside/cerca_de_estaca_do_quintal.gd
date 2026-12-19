class_name CercaDeEstacaDoQuintal
extends RefCounted

## Fatia 2016: a cerca de estaca do quintal marcou o limite do pomar com a madeira encardida de sempre e a visita que apoiou na cerca de estaca do quintal olhou a horta do vizinho e cada visita rendia prata

const PRECO_CERCAESTACA := 4897
const GORJETA_CERCAESTACA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CERCAESTACA)
	comprada = true

static func gorjeta_cercaestaca() -> int:
	return GORJETA_CERCAESTACA if comprada else 0
