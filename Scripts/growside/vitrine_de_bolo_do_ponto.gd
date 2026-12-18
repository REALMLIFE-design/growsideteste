class_name VitrineDeBoloDoPonto
extends RefCounted

## Fatia 1442: a vitrine de bolo na entrada do ponto mostrava a fatia do dia e a visita que olhava a vitrine já apontava com o dedo antes de pedir e cada visita rendia prata

const PRECO_vitrinebolo := 3175
const GORJETA_vitrinebolo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_vitrinebolo)
	comprada = true

static func gorjeta_vitrinebolo() -> int:
	return GORJETA_vitrinebolo if comprada else 0
