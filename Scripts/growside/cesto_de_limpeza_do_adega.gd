class_name CestoDeLimpezaDoAdega
extends RefCounted

## Fatia 3575: Cesto de Limpeza da Adega, O cesto de limpeza da adega recolhia os copos que a roda havia deixado no chao..

const PRECO_LIMPEZA := 9238
const GORJETA_LIMPEZA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIMPEZA)
	comprada = true

static func gorjeta_limpeza() -> int:
	return GORJETA_LIMPEZA if comprada else 0
