class_name EscaninhoDaGuichetaDoPonto
extends RefCounted

## Fatia 3202: escaninho de madeira onde a guicheta separa moeda de nota

const PRECO_ESCANINHOGUICHETA := 8455
const GORJETA_ESCANINHOGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESCANINHOGUICHETA)
	comprada = true

static func gorjeta_escaninhoguicheta() -> int:
	return GORJETA_ESCANINHOGUICHETA if comprada else 0
