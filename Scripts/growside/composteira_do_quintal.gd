class_name ComposteiraDoQuintal
extends RefCounted

## Fatia 1761: a composteira do quintal transformava o resto da horta em adubo e a visita que cuidava da composteira do quintal levava mudas de presente e cada visita rendia prata

const PRECO_composteira := 4132
const GORJETA_composteira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_composteira)
	comprada = true

static func gorjeta_composteira() -> int:
	return GORJETA_composteira if comprada else 0
