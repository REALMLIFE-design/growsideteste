class_name BandejaDeDomingoDoBar
extends RefCounted

## Fatia 2003: a bandeja de domingo do bar circulou entre as mesas da feira com o petisco da casa e o fregues que pegou na bandeja de domingo do bar provou o torresmo crocante e cada visita rendia prata

const PRECO_BANDEJADOMINGO := 4858
const GORJETA_BANDEJADOMINGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANDEJADOMINGO)
	comprada = true

static func gorjeta_bandejadomingo() -> int:
	return GORJETA_BANDEJADOMINGO if comprada else 0
