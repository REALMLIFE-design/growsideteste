class_name CasquinhaDoBoloDoBar
extends RefCounted

## Fatia 2928: a casquinha do bolo do bar de waffle velho acompanhava o café da tarde e a visita que pediu o bolo com casquinha do bolo meteu o crocante na primeira colherada e cada visita rendia prata

const PRECO_CASQUINHABOLO := 7633
const GORJETA_CASQUINHABOLO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CASQUINHABOLO)
	comprada = true

static func gorjeta_casquinhobolo() -> int:
	return GORJETA_CASQUINHABOLO if comprada else 0
