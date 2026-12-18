class_name TabuletaDeSaldoDaEsquina
extends RefCounted

## Fatia 2119: a tabuleta de saldo da esquina anunciou o acerto da semana com a giz lavando de sempre e a visita que leu a tabuleta de saldo da esquina e cada visita rendia prata

const PRECO_TABSALDO := 5206
const GORJETA_TABSALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TABSALDO)
	comprada = true

static func gorjeta_tabsaldo() -> int:
	return GORJETA_TABSALDO if comprada else 0
