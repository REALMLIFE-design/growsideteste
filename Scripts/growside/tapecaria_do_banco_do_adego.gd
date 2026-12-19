class_name TapecariaDoBancoDoAdego
extends RefCounted

## Fatia 2940: a tapecaria do banco do adego de retalhos da vovo vestia o banco da porta e a visita que sentou na tapecaria do banco demorou a rodada inteira e cada visita rendia prata

const PRECO_TAPECARIABANCO := 7669
const GORJETA_TAPECARIABANCO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAPECARIABANCO)
	comprada = true

static func gorjeta_tapecariabanco() -> int:
	return GORJETA_TAPECARIABANCO if comprada else 0
