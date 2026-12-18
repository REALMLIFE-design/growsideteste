class_name CaixaDeLatasDoPonto
extends RefCounted

## Fatia 2282: caixa de latas que guardava tampa e sardinha e cada visita rendia prata

const PRECO_CALATAS := 5695
const GORJETA_CALATAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CALATAS)
	comprada = true

static func gorjeta_calatas() -> int:
	return GORJETA_CALATAS if comprada else 0
