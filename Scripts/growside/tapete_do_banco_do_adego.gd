class_name TapeteDoBancoDoAdego
extends RefCounted

## Fatia 2990: o tapete do banco do adego de tear da dona forrou o banco do balcao e a visita que sentou no tapete do banco demorou duas rodadas pra levantar e cada visita rendia prata

const PRECO_TAPETEBANCO := 7819
const GORJETA_TAPETEBANCO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAPETEBANCO)
	comprada = true

static func gorjeta_tapetebanco() -> int:
	return GORJETA_TAPETEBANCO if comprada else 0
