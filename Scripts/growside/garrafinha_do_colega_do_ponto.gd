class_name GarrafinhaDoColegaDoPonto
extends RefCounted

## Fatia 3002: a garrafinha do colega do ponto de bolso da mochila dividia o suco da viagem e a visita que emprestou a garrafinha do colega ganhou o assento da frente na volta e cada visita rendia prata

const PRECO_GARRAFINHACOLEGA := 7855
const GORJETA_GARRAFINHACOLEGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GARRAFINHACOLEGA)
	comprada = true

static func gorjeta_garrafinhacolega() -> int:
	return GORJETA_GARRAFINHACOLEGA if comprada else 0
