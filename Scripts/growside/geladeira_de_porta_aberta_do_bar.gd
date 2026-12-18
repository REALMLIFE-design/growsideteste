class_name GeladeiraDePortaAbertaDoBar
extends RefCounted

## Fatia 1418: a geladeira de porta aberta com cortina de plástico no bar mostrava o estoque da noite e a visita que abria a geladeira sentia o frio escorrer pelo braço e escolhia a gelada na hora e cada visita rendia prata

const PRECO_GELADEIRABAR := 3103
const GORJETA_GELADEIRABAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GELADEIRABAR)
	comprada = true

static func gorjeta_geladeirabar() -> int:
	return GORJETA_GELADEIRABAR if comprada else 0
