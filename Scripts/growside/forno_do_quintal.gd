class_name FornoDoQuintal
extends RefCounted

## Fatia 1806: o forno do quintal assava o pão de sábado na lenha do fundo e a visita que tirava do forno do quintal levava o pão quente pra mesa e cada visita rendia prata

const PRECO_forno := 4267
const GORJETA_forno := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_forno)
	comprada = true

static func gorjeta_forno() -> int:
	return GORJETA_forno if comprada else 0
