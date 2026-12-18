class_name LixeiraDaGuichetaDoPonto
extends RefCounted

## Fatia 3177: lixeira pequenina so pro papel dos bilhetes picados

const PRECO_LIXEIRAGUICHETA := 8380
const GORJETA_LIXEIRAGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIXEIRAGUICHETA)
	comprada = true

static func gorjeta_lixeiraguicheta() -> int:
	return GORJETA_LIXEIRAGUICHETA if comprada else 0
