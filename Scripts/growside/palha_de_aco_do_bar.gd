class_name PalhaDeAcoDoBar
extends RefCounted

## Fatia 3703: Palha de Aco do Bar, A palha de aero do bar removia a gordura dos panelas e frigideiras..

const PRECO_LIMPEZA := 9366
const GORJETA_LIMPEZA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIMPEZA)
	comprada = true

static func gorjeta_limpeza() -> int:
	return GORJETA_LIMPEZA if comprada else 0
