class_name GangorraDeTabelaDoQuintal
extends RefCounted

## Fatia 2021: a gangorra de tabela do quintal balancou na brincadeira das criancas com a tábua remendada de sempre e a visita que sentou na gangorra de tabela do quintal e cada visita rendia prata

const PRECO_GANGORRATABELA := 4912
const GORJETA_GANGORRATABELA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GANGORRATABELA)
	comprada = true

static func gorjeta_gangorratabela() -> int:
	return GORJETA_GANGORRATABELA if comprada else 0
