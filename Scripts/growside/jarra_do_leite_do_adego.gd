class_name JarraDoLeiteDoAdego
extends RefCounted

## Fatia 2925: a jarra do leite do adego de esmalte branco esperava o café do fregues da manha e a visita que pediu com leite na jarra do leite tomou o café cremoso da casa e cada visita rendia prata

const PRECO_JARRALEITE := 7624
const GORJETA_JARRALEITE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JARRALEITE)
	comprada = true

static func gorjeta_jarraleite() -> int:
	return GORJETA_JARRALEITE if comprada else 0
