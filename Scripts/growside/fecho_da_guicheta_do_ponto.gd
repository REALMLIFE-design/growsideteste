class_name FechoDaGuichetaDoPonto
extends RefCounted

## Fatia 3317: O fecho mola da guicheta do ponto, que bate no fechamento e avisa que a linha acabou por hoje.

const PRECO_FECHOGUICHETA := 8800
const GORJETA_FECHOGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FECHOGUICHETA)
	comprada = true

static func gorjeta_fechoguicheta() -> int:
	return GORJETA_FECHOGUICHETA if comprada else 0
