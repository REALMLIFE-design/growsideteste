class_name EsponjaDeLimpezaDoBar
extends RefCounted

## Fatia 3783: Esponja de Limpeza do Bar, A esponja de limpeza do bar removia a sujeira das mesas da visita..

const PRECO_LIMPEZA := 9446
const GORJETA_LIMPEZA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIMPEZA)
	comprada = true

static func gorjeta_limpeza() -> int:
	return GORJETA_LIMPEZA if comprada else 0
