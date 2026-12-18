class_name RegadorDeChuvaDoQuintal
extends RefCounted

## Fatia 2106: o regador de chuva do quintal borrifou a horta da manhã com o crivo entupido de sempre e a visita que carregou o regador de chuva do quintal e cada visita rendia prata

const PRECO_REGADORCHUVA := 5167
const GORJETA_REGADORCHUVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_REGADORCHUVA)
	comprada = true

static func gorjeta_regadorchuva() -> int:
	return GORJETA_REGADORCHUVA if comprada else 0
