class_name CasquinhaDeSiriDoBar
extends RefCounted

## Fatia 1923: a casquinha de siri do bar saía da panela de barro com cheiro de dendê e o fregues que raspa a casquinha de siri do bar no pão pedia a rodada pra celebrar e cada visita rendia prata

const PRECO_casquinhasiri := 4618
const GORJETA_casquinhasiri := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_casquinhasiri)
	comprada = true

static func gorjeta_casquinhasiri() -> int:
	return GORJETA_casquinhasiri if comprada else 0
