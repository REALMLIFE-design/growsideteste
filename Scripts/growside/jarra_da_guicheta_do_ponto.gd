class_name JarraDaGuichetaDoPonto
extends RefCounted

## Fatia 3227: jarra de plastico onde a guicheta guarda agua fresca pro turno

const PRECO_JARRAGUICHETA := 8530
const GORJETA_JARRAGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JARRAGUICHETA)
	comprada = true

static func gorjeta_jarraguicheta() -> int:
	return GORJETA_JARRAGUICHETA if comprada else 0
