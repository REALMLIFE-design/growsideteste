class_name EscondidinhoDoBar
extends RefCounted

## Fatia 1818: o escondidinho do bar saía gratinado na travessa de barro e o fregues que provava o escondidinho do bar pedia a receita pro dono e cada visita rendia prata

const PRECO_escondidinho := 4303
const GORJETA_escondidinho := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_escondidinho)
	comprada = true

static func gorjeta_escondidinho() -> int:
	return GORJETA_escondidinho if comprada else 0
