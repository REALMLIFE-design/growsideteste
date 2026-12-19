class_name CaixaDeBiscoitoDoPonto
extends RefCounted

## Fatia 1457: a caixa de biscoito amassada no balcão do ponto guardava o sequilho da tarde e a visita que abria a caixa comia dois biscoitos e pedia o café sem açúcar e cada visita rendia prata

const PRECO_caixabiscoito := 3220
const GORJETA_caixabiscoito := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_caixabiscoito)
	comprada = true

static func gorjeta_caixabiscoito() -> int:
	return GORJETA_caixabiscoito if comprada else 0
