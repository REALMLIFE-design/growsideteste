class_name CestoDeLimpezaDoBar
extends RefCounted

## Fatia 3565: Cesto de limpeza, o cesto de limpeza no bar guardava os panos de limpa e deixava o balcao limpo.

const PRECO_LIMPEZA := 9228
const GORJETA_LIMPEZA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIMPEZA)
	comprada = true

static func gorjeta_limpeza() -> int:
	return GORJETA_LIMPEZA if comprada else 0
