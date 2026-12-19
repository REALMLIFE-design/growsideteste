class_name BuchaDeAcoDoBar
extends RefCounted

## Fatia 3793: Bucha de Aco do Bar, A bucha de aco do bar removia a sujeira incrustada dos utensilios..

const PRECO_LIMPEZA := 9456
const GORJETA_LIMPEZA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIMPEZA)
	comprada = true

static func gorjeta_limpeza() -> int:
	return GORJETA_LIMPEZA if comprada else 0
