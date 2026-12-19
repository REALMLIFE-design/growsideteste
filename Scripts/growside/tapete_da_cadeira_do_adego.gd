class_name TapeteDaCadeiraDoAdego
extends RefCounted

## Fatia 3025: o tapete da cadeira do adego de tear da dona forrou o assento da cadeira da janela e a visita que sentou no tapete da cadeira demorou o pôr do sol inteiro e cada visita rendia prata

const PRECO_TAPETECADEIRA := 7924
const GORJETA_TAPETECADEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAPETECADEIRA)
	comprada = true

static func gorjeta_tapetecadeira() -> int:
	return GORJETA_TAPETECADEIRA if comprada else 0
