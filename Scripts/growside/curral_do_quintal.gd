class_name CurralDoQuintal
extends RefCounted

## Fatia 1486: o curral de estaca no fundo do quintal guardava a cabrita da casa e a visita que dava folha pro curral ouvia a cabrita berrando de contentamento e cada visita rendia prata

const PRECO_curral := 3307
const GORJETA_curral := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_curral)
	comprada = true

static func gorjeta_curral() -> int:
	return GORJETA_curral if comprada else 0
