class_name CopoDaGuichetaDoPonto
extends RefCounted

## Fatia 3192: copo de agua que a guicheta divide com o cobrador no calor

const PRECO_COPOGUICHETA := 8425
const GORJETA_COPOGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COPOGUICHETA)
	comprada = true

static func gorjeta_copoguicheta() -> int:
	return GORJETA_COPOGUICHETA if comprada else 0
