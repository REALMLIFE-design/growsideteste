class_name PoteDeCanelaDoPonto
extends RefCounted

## Fatia 1332: o pote de canela junto ao açúcar do ponto polvilhava o cappuccino da casa e a visita que sentia o cheiro já sabia que o bolo tava no forno e cada visita rendia prata

const PRECO_CANELA := 2845
const GORJETA_CANELA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANELA)
	comprada = true

static func gorjeta_canela() -> int:
	return GORJETA_CANELA if comprada else 0
