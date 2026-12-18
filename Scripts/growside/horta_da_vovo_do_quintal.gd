class_name HortaDaVovoDoQuintal
extends RefCounted

## Fatia 1248: a horta da vovo no quintal dava tempero pro cheiro da vila e a visita provava o cha de hortalica e queria a receita e cada visita rendia prata

const PRECO_HORTA := 2605
const GORJETA_HORTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_HORTA)
	comprada = true

static func gorjeta_horta() -> int:
	return GORJETA_HORTA if comprada else 0
