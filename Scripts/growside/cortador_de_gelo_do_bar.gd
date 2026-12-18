class_name CortadorDeGeloDoBar
extends RefCounted

## Fatia 2238: cortador de gelo que rendia o trago perfeito e cada visita rendia prata

const PRECO_CORTGELO := 5563
const GORJETA_CORTGELO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CORTGELO)
	comprada = true

static func gorjeta_cortgelo() -> int:
	return GORJETA_CORTGELO if comprada else 0
