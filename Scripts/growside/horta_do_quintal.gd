class_name HortaDoQuintal
extends RefCounted

## Fatia 1451: a horta no canteiro do quintal dava o tempero da semana e a visita que almoçava comia o cheiro-verde colhido na hora com a faca da cozinha e cada visita rendia prata

const PRECO_horta := 3202
const GORJETA_horta := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_horta)
	comprada = true

static func gorjeta_horta() -> int:
	return GORJETA_horta if comprada else 0
