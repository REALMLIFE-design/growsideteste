class_name GamelaDasLaranjasDaEsquina
extends RefCounted

## Fatia 2854: a gamela das laranjas da esquina de madeira de cedro empilhava a piramide do balcao de madeira e a visita que comprava a gamela de laranja inteira levava a laranja da ponta de brinde e cada visita rendia prata

const PRECO_GAMELALARANJA := 7411
const GORJETA_GAMELALARANJA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GAMELALARANJA)
	comprada = true

static func gorjeta_gamellaranja() -> int:
	return GORJETA_GAMELALARANJA if comprada else 0
