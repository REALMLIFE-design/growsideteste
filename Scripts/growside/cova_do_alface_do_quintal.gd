class_name CovaDoAlfaceDoQuintal
extends RefCounted

## Fatia 2861: a cova do alface do quintal brotava na sombra da parede do fundo e a visita que colhia o alface da cova levava a salada do almoço de terça e cada visita rendia prata

const PRECO_COVAALFACE := 7432
const GORJETA_COVAALFACE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAALFACE)
	comprada = true

static func gorjeta_covaalface() -> int:
	return GORJETA_COVAALFACE if comprada else 0
