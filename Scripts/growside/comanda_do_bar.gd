class_name ComandaDoBar
extends RefCounted

## Fatia 1748: a comanda do bar anotava o pedido do fregues no papel picado do balcão e o fregues que assinava a comanda do bar voltava pra zerar a dívida na sexta e cada visita rendia prata

const PRECO_comanda := 4093
const GORJETA_comanda := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_comanda)
	comprada = true

static func gorjeta_comanda() -> int:
	return GORJETA_comanda if comprada else 0
