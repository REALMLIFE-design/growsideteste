class_name FreioDaGuichetaDoPonto
extends RefCounted

## Fatia 3352: O freio de couro da guicheta, parando a portinhola no ponto certo sem estralar demais.

const PRECO_FREIOGUICHETA := 8905
const GORJETA_FREIOGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FREIOGUICHETA)
	comprada = true

static func gorjeta_freioguicheta() -> int:
	return GORJETA_FREIOGUICHETA if comprada else 0
