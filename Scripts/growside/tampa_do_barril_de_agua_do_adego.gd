class_name TampaDoBarrilDeAguaDoAdego
extends RefCounted

## Fatia 2885: a tampa do barril de agua do adego de tampa de madeira cobria a agua fresca do fundo da casa e a visita que levantava a tampa do barril de agua achava a cuia cheia e cada visita rendia prata

const PRECO_TAMPABARRILAGUA := 7504
const GORJETA_TAMPABARRILAGUA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPABARRILAGUA)
	comprada = true

static func gorjeta_tampabarrilagua() -> int:
	return GORJETA_TAMPABARRILAGUA if comprada else 0
