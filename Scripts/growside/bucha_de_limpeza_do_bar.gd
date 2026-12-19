class_name BuchaDeLimpezaDoBar
extends RefCounted

## Fatia 3803: Bucha de Limpeza do Bar, A bucha de limpeza do bar removia a sujeira dos cantinhos da casa..

const PRECO_LIMPEZA := 9466
const GORJETA_LIMPEZA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIMPEZA)
	comprada = true

static func gorjeta_limpeza() -> int:
	return GORJETA_LIMPEZA if comprada else 0
