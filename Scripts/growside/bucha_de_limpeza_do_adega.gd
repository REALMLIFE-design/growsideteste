class_name BuchaDeLimpezaDoAdega
extends RefCounted

## Fatia 3624: Bucha de Limpeza da Adega, A bucha de limpeza da adega removia a poeira dos toneis de vinho..

const PRECO_LIMPEZA := 9287
const GORJETA_LIMPEZA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIMPEZA)
	comprada = true

static func gorjeta_limpeza() -> int:
	return GORJETA_LIMPEZA if comprada else 0
