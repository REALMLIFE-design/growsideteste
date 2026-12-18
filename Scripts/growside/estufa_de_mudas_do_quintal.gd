class_name EstufaDeMudasDoQuintal
extends RefCounted

## Fatia 2156: a estufa de mudas do quintal criava a muda da horta no plástico de sempre e cada visita rendia prata

const PRECO_ESTUFAMUDAS := 5317
const GORJETA_ESTUFAMUDAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESTUFAMUDAS)
	comprada = true

static func gorjeta_estufamudas() -> int:
	return GORJETA_ESTUFAMUDAS if comprada else 0
