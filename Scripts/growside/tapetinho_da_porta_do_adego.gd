class_name TapetinhoDaPortaDoAdego
extends RefCounted

## Fatia 2775: o tapetinho da porta do adego era de fibra de piaçava e a visita que limpava o sapato no tapetinho entrava no cheiro do vinho velho e cada visita rendia prata

const PRECO_TAPETINHO := 7174
const GORJETA_TAPETINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAPETINHO)
	comprada = true

static func gorjeta_tapetinho() -> int:
	return GORJETA_TAPETINHO if comprada else 0
