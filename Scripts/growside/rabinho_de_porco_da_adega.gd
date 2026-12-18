class_name RabinhoDePorcoDaAdega
extends RefCounted

## Fatia 2305: rabinho de porco que temperava o feijao e cada visita rendia prata

const PRECO_RABINHO := 5764
const GORJETA_RABINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RABINHO)
	comprada = true

static func gorjeta_rabinho() -> int:
	return GORJETA_RABINHO if comprada else 0
