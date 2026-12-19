class_name RegadorDePlantasDoQuintal
extends RefCounted

## Fatia 3602: Regador de Plantas do Quintal, O regador de plantas do quintal molhava as mudas no fim da tarde..

const PRECO_REGADOR := 9265
const GORJETA_REGADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_REGADOR)
	comprada = true

static func gorjeta_regador() -> int:
	return GORJETA_REGADOR if comprada else 0
