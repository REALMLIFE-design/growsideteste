class_name RegadorDeMudasDoQuintalLote3883
extends RefCounted

## Fatia 3883: Regador de Mudas do Quintal, O regador de mudas do quintal umedecia as mudas da dona..

const PRECO_MUDAS_3883 := 9546
const GORJETA_MUDAS_3883 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MUDAS_3883)
	comprada = true

static func gorjeta_mudas_3883() -> int:
	return GORJETA_MUDAS_3883 if comprada else 0
