class_name CandeeiroDaEsquina
extends RefCounted

## Fatia 1449: o candeeiro de querosene na esquina da vila era o poste do povo e a visita que passava de noite acendia o candeeiro e ficava mais um papo e cada visita rendia prata

const PRECO_candeeiro := 3196
const GORJETA_candeeiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_candeeiro)
	comprada = true

static func gorjeta_candeeiro() -> int:
	return GORJETA_candeeiro if comprada else 0
