class_name RasteloDeMudasDoQuintal
extends RefCounted

## Fatia 3782: Rastelo de Mudas do Quintal, O rastelo de mudas do quintal nivelava a base das mudas de planta..

const PRECO_MUDAS := 9445
const GORJETA_MUDAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MUDAS)
	comprada = true

static func gorjeta_mudas() -> int:
	return GORJETA_MUDAS if comprada else 0
