class_name CardapioAMaoDoBar
extends RefCounted

## Fatia 2018: o cardapio a mao do bar circulou entre as mesas com as paginas amassadas de sempre e o fregues que escolheu no cardapio a mao do bar e cada visita rendia prata

const PRECO_CARDAPIOAMAO := 4903
const GORJETA_CARDAPIOAMAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CARDAPIOAMAO)
	comprada = true

static func gorjeta_cardapioamao() -> int:
	return GORJETA_CARDAPIOAMAO if comprada else 0
