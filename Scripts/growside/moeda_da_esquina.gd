class_name MoedaDaEsquina
extends RefCounted

## Fatia 1834: a moeda da esquina decidia o time na cara ou coroa da calçada e a molecada que jogava a moeda da esquina arrumava o jogo do quarteirão e cada visita rendia prata

const PRECO_moeda := 4351
const GORJETA_moeda := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_moeda)
	comprada = true

static func gorjeta_moeda() -> int:
	return GORJETA_moeda if comprada else 0
