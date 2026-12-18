class_name PortaDaGuichetaDoPonto
extends RefCounted

## Fatia 3187: portinha de tela que a guicheta fecha na hora do lanche

const PRECO_PORTAGUICHETA := 8410
const GORJETA_PORTAGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTAGUICHETA)
	comprada = true

static func gorjeta_portaguicheta() -> int:
	return GORJETA_PORTAGUICHETA if comprada else 0
