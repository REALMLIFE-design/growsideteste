class_name VaralDeToalhaDoQuintal
extends RefCounted

## Fatia 1911: o varal de toalha do quintal estendia o pano branco entre os dois postes e a visita que passava sob o varal de toalha do quintal sentia o cheiro do sol no tecido e cada visita rendia prata

const PRECO_varaltoalha := 4582
const GORJETA_varaltoalha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_varaltoalha)
	comprada = true

static func gorjeta_varaltoalha() -> int:
	return GORJETA_varaltoalha if comprada else 0
