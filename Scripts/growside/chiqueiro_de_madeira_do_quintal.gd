class_name ChiqueiroDeMadeiraDoQuintal
extends RefCounted

## Fatia 2026: o chiqueiro de madeira do quintal abrigou a cria da vovo com as tábuas largas de sempre e a visita que alimentou o chiqueiro de madeira do quintal e cada visita rendia prata

const PRECO_CHIQUEIROMADEIRA := 4927
const GORJETA_CHIQUEIROMADEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHIQUEIROMADEIRA)
	comprada = true

static func gorjeta_chiqueiromadeira() -> int:
	return GORJETA_CHIQUEIROMADEIRA if comprada else 0
