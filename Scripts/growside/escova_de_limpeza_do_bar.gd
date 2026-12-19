class_name EscovaDeLimpezaDoBar
extends RefCounted

## Fatia 3763: Escova de Limpeza do Bar, A escova de limpeza do bar removia a sujeira dos cantinhos da casa..

const PRECO_LIMPEZA := 9426
const GORJETA_LIMPEZA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIMPEZA)
	comprada = true

static func gorjeta_limpeza() -> int:
	return GORJETA_LIMPEZA if comprada else 0
