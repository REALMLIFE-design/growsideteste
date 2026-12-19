class_name BaldeDeGeloDoBar
extends RefCounted

## Fatia 1568: o balde de gelo do bar refrescava a garrafa da mesa do fundo e a visita que servia a gelada do balde esticava a conversa da tarde e cada visita rendia prata

const PRECO_balde := 3553
const GORJETA_balde := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_balde)
	comprada = true

static func gorjeta_balde() -> int:
	return GORJETA_balde if comprada else 0
