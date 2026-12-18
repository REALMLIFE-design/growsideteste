class_name CadernoDeEncomendaDoPonto
extends RefCounted

## Fatia 1322: o caderno de encomenda gasto no balcão do ponto guardava o pedido de bolo da festa e a visita que encomendava já virava cliente da próxima e cada visita rendia prata

const PRECO_CADERNO := 2815
const GORJETA_CADERNO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CADERNO)
	comprada = true

static func gorjeta_caderno() -> int:
	return GORJETA_CADERNO if comprada else 0
