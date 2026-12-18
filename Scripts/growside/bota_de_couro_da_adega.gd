class_name BotaDeCouroDaAdega
extends RefCounted

## Fatia 2070: a bota de couro da adega guardou a poeira do porão com o couro rachado de sempre e o fregues que deixou a bota de couro da adega na entrada e cada visita rendia prata

const PRECO_BOTACOURO := 5059
const GORJETA_BOTACOURO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BOTACOURO)
	comprada = true

static func gorjeta_botacouro() -> int:
	return GORJETA_BOTACOURO if comprada else 0
