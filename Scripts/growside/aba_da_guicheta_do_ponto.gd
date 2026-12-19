class_name AbaDaGuichetaDoPonto
extends RefCounted

## Fatia 3322: A aba de zinco em cima da guicheta, que protege o troco da chuva da tarde de verao.

const PRECO_ABAGUICHETA := 8815
const GORJETA_ABAGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ABAGUICHETA)
	comprada = true

static func gorjeta_abaguicheta() -> int:
	return GORJETA_ABAGUICHETA if comprada else 0
