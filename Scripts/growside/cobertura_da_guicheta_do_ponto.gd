class_name CoberturaDaGuichetaDoPonto
extends RefCounted

## Fatia 3207: cobertura de chapa que protege a guicheta da chuva de fim de tarde

const PRECO_COBERTURAGUICHETA := 8470
const GORJETA_COBERTURAGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COBERTURAGUICHETA)
	comprada = true

static func gorjeta_coberturaguicheta() -> int:
	return GORJETA_COBERTURAGUICHETA if comprada else 0
