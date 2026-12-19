class_name TampeDoBarroDoPonto
extends RefCounted

## Fatia 1862: o tampe de barro do ponto guardava o doce da semana na prateleira do balcão e a visita que destampava o tampe de barro do ponto levava dois na saudade e cada visita rendia prata

const PRECO_tampe := 4435
const GORJETA_tampe := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tampe)
	comprada = true

static func gorjeta_tampe() -> int:
	return GORJETA_tampe if comprada else 0
