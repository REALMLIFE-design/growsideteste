class_name TabuaDeFrios2DoBar
extends RefCounted

## Fatia 2038: a segunda tabua de frios do bar distribuiu as porções da casa cheia com os palitos enfileirados de sempre e o fregues que serviu a segunda tabua de frios do bar e cada visita rendia prata

const PRECO_TABUAFRIOS2 := 4963
const GORJETA_TABUAFRIOS2 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TABUAFRIOS2)
	comprada = true

static func gorjeta_tabuafrios2() -> int:
	return GORJETA_TABUAFRIOS2 if comprada else 0
