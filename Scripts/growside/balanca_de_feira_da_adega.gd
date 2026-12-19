class_name BalancaDeFeiraDaAdega
extends RefCounted

## Fatia 1355: a balança de dois pratos no balcão da adega pesava o queijo da serra com justiça e o fregues que conferia o peso saia confiando pra sempre e cada visita rendia prata

const PRECO_BALANCA := 2914
const GORJETA_BALANCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALANCA)
	comprada = true

static func gorjeta_balanca() -> int:
	return GORJETA_BALANCA if comprada else 0
