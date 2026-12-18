class_name FitaDoPonto
extends RefCounted

## Fatia 1772: a fita do ponto embrulhava o presente do fregues na esteira do balcão e a visita que levava a fita do ponto voltava no aniversário do filho e cada visita rendia prata

const PRECO_fita := 4165
const GORJETA_fita := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_fita)
	comprada = true

static func gorjeta_fita() -> int:
	return GORJETA_fita if comprada else 0
