class_name BatataDoBar
extends RefCounted

## Fatia 1788: a batata do bar saía fumaçando na cumbuca do centro e o fregues que beliscava a batata do bar pedia outra cumbuca pra mesa e cada visita rendia prata

const PRECO_batata := 4213
const GORJETA_batata := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_batata)
	comprada = true

static func gorjeta_batata() -> int:
	return GORJETA_batata if comprada else 0
