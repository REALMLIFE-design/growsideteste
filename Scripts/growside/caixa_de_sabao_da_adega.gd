class_name CaixaDeSabaoDaAdega
extends RefCounted

## Fatia 2400: Caixa de sabao amarela na adega e cada visita rendia prata

const PRECO_caixsabao := 6049
const GORJETA_caixsabao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_caixsabao)
	comprada = true

static func gorjeta_caixsabao() -> int:
	return GORJETA_caixsabao if comprada else 0
