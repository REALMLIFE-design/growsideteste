class_name LataDoGeloDoBar
extends RefCounted

## Fatia 2953: a lata do gelo do bar de latão furado escorria a agua do gelo no chão do balcão e a visita que meteu a mão na lata do gelo achou a ultima gelada do fundo e cada visita rendia prata

const PRECO_LATAGELO := 7708
const GORJETA_LATAGELO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LATAGELO)
	comprada = true

static func gorjeta_latagelo() -> int:
	return GORJETA_LATAGELO if comprada else 0
