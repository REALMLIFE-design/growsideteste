class_name CaixaDeIsoporDoBar
extends RefCounted

## Fatia 2058: a caixa de isopor do bar gelou os frangos da tarde com o gelo derretendo de sempre e o fregues que esperou o pedido na caixa de isopor do bar e cada visita rendia prata

const PRECO_CAIXAISOPOR := 5023
const GORJETA_CAIXAISOPOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXAISOPOR)
	comprada = true

static func gorjeta_caixaisopor() -> int:
	return GORJETA_CAIXAISOPOR if comprada else 0
