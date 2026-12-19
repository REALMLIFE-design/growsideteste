class_name RedeDaGuichetaDoPonto
extends RefCounted

## Fatia 3282: rede de pesca que protege o vidro da guicheta na festa

const PRECO_REDEGUICHETA := 8695
const GORJETA_REDEGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_REDEGUICHETA)
	comprada = true

static func gorjeta_redeguicheta() -> int:
	return GORJETA_REDEGUICHETA if comprada else 0
