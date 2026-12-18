class_name RefletorDaGuichetaDoPonto
extends RefCounted

## Fatia 3237: refletor de moto reaproveitado que ilumina a guicheta de madrugada

const PRECO_REFLETORGUICHETA := 8560
const GORJETA_REFLETORGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_REFLETORGUICHETA)
	comprada = true

static func gorjeta_refletorguicheta() -> int:
	return GORJETA_REFLETORGUICHETA if comprada else 0
