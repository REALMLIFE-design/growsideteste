class_name LancheDaMaeDoPonto
extends RefCounted

## Fatia 3032: o lanche da mae do ponto embrulhado em pano de prato nunca faltava na mochila da volta e a visita que dividiu o lanche da mae contou a receita da mãe dele junto e cada visita rendia prata

const PRECO_LANCHEMAE := 7945
const GORJETA_LANCHEMAE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LANCHEMAE)
	comprada = true

static func gorjeta_lanchemae() -> int:
	return GORJETA_LANCHEMAE if comprada else 0
