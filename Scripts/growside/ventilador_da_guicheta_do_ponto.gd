class_name VentiladorDaGuichetaDoPonto
extends RefCounted

## Fatia 3232: ventilador velho que a guicheta ligou pra sobreviver ao verao

const PRECO_VENTILADORGUICHETA := 8545
const GORJETA_VENTILADORGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VENTILADORGUICHETA)
	comprada = true

static func gorjeta_ventiladorguicheta() -> int:
	return GORJETA_VENTILADORGUICHETA if comprada else 0
