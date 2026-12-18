class_name CampainhaDeCordaDoBar
extends RefCounted

## Fatia 2063: a campainha de corda do bar avisou a chegada da rodada com o sino trêmulo de sempre e o fregues que puxou a campainha de corda do bar e cada visita rendia prata

const PRECO_CAMPAINHACORDA := 5038
const GORJETA_CAMPAINHACORDA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAMPAINHACORDA)
	comprada = true

static func gorjeta_ampainhacorda() -> int:
	return GORJETA_CAMPAINHACORDA if comprada else 0
