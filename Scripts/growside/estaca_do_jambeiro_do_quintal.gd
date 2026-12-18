class_name EstacaDoJambeiroDoQuintal
extends RefCounted

## Fatia 2781: a estaca do jambeiro do quintal amparava o pombo pesado de jambo e a visita que colhia o jambo da estaca levava o docinho da fruta madura e cada visita rendia prata

const PRECO_ESTACA := 7192
const GORJETA_ESTACA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESTACA)
	comprada = true

static func gorjeta_estaca() -> int:
	return GORJETA_ESTACA if comprada else 0
