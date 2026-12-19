class_name QueijoDaAdega
extends RefCounted

## Fatia 1765: o queijo da adega acompanhava o vinho na tábua do balcão e o fregues que provava o queijo da adega fechava a noite com a garrafa inteira e cada visita rendia prata

const PRECO_queijo := 4144
const GORJETA_queijo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_queijo)
	comprada = true

static func gorjeta_queijo() -> int:
	return GORJETA_queijo if comprada else 0
