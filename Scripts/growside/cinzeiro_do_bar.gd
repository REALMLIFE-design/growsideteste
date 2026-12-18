class_name CinzeiroDoBar
extends RefCounted

## Fatia 2203: o cinzeiro do bar acompanhou a prosa da mesa de sempre e cada visita rendia prata

const PRECO_CINZEIRO := 5458
const GORJETA_CINZEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CINZEIRO)
	comprada = true

static func gorjeta_cinzeiro() -> int:
	return GORJETA_CINZEIRO if comprada else 0
