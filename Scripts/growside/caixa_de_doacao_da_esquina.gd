class_name CaixaDeDoaçãoDaEsquina
extends RefCounted

## Fatia 1549: a caixa de doação da esquina juntava o troco do natal da vila e a visita que jogava a moeda entrava no ano com a alma leve e cada visita rendia prata

const PRECO_doacao := 3496
const GORJETA_doacao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_doacao)
	comprada = true

static func gorjeta_doacao() -> int:
	return GORJETA_doacao if comprada else 0
