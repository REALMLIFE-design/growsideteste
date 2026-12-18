class_name BicaDoQuintal
extends RefCounted

## Fatia 1631: a bica do quintal cantava a água da torneira na lata do cimento e a visita que lavava a mão na bica refrescava o dia quente da lavagem e cada visita rendia prata

const PRECO_bica := 3742
const GORJETA_bica := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bica)
	comprada = true

static func gorjeta_bica() -> int:
	return GORJETA_bica if comprada else 0
