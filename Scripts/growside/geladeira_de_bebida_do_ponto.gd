class_name GeladeiraDeBebidaDoPonto
extends RefCounted

## Fatia 1602: a geladeira de bebida do ponto cantava o motor da tarde cheia de refresco e a visita que abria a geladeira escolhia o refresco mais frio e cada visita rendia prata

const PRECO_geladeira := 3655
const GORJETA_geladeira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_geladeira)
	comprada = true

static func gorjeta_geladeira() -> int:
	return GORJETA_geladeira if comprada else 0
