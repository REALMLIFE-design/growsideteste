class_name EsponjaDeAcoDoBar
extends RefCounted

## Fatia 3773: Esponja de Aco do Bar, A esponja de aco do bar removia a gordura das panelas e frigideiras..

const PRECO_LIMPEZA := 9436
const GORJETA_LIMPEZA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIMPEZA)
	comprada = true

static func gorjeta_limpeza() -> int:
	return GORJETA_LIMPEZA if comprada else 0
