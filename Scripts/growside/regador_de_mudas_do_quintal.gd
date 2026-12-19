class_name RegadorDeMudasDoQuintal
extends RefCounted

## Fatia 3812: Regador de Mudas do Quintal, O regador de mudas do quintal molhava as mudas no fim da tarde..

const PRECO_MUDAS := 9475
const GORJETA_MUDAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MUDAS)
	comprada = true

static func gorjeta_mudas() -> int:
	return GORJETA_MUDAS if comprada else 0
