class_name VaralDeErvasDoQuintal
extends RefCounted

## Fatia 1401: o varal de ervas no sol do quintal secava o boldo e o hortelã do chá e a visita que colhia as ervas secas levava o chá da noite de presente e cada visita rendia prata

const PRECO_VARALERVAS := 3052
const GORJETA_VARALERVAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VARALERVAS)
	comprada = true

static func gorjeta_varalervas() -> int:
	return GORJETA_VARALERVAS if comprada else 0
