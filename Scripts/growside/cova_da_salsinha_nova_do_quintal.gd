class_name CovaDaSalsinhaNovaDoQuintal
extends RefCounted

## Fatia 3071: a cova da salsinha nova do quintal levantou o tufinho verde na beira do canteiro da semana e a visita que cortou a salsinha nova da cova levou o cheirinho da panela inteira e cada visita rendia prata

const PRECO_COVASALSINHANOVA := 8062
const GORJETA_COVASALSINHANOVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVASALSINHANOVA)
	comprada = true

static func gorjeta_covasalsinhanova() -> int:
	return GORJETA_COVASALSINHANOVA if comprada else 0
