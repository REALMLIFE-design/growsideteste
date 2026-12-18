class_name CaixaDaAdega
extends RefCounted

## Fatia 1715: a caixa da adega chegava lacrada do interior com o vinho da safra e o fregues que esperava a caixa da adega reservava a garrafa do domingo e cada visita rendia prata

const PRECO_caixa := 3994
const GORJETA_caixa := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_caixa)
	comprada = true

static func gorjeta_caixa() -> int:
	return GORJETA_caixa if comprada else 0
