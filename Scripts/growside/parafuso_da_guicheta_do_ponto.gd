class_name ParafusoDaGuichetaDoPonto
extends RefCounted

## Fatia 3287: Um parafuso frouxo da guicheta que o Nino aperta pra linha do onibus nao chavear no meio da fila.

const PRECO_PARAFUSOGUICHETA := 8710
const GORJETA_PARAFUSOGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PARAFUSOGUICHETA)
	comprada = true

static func gorjeta_gorjeta_parafusoguicheta() -> int:
	return GORJETA_PARAFUSOGUICHETA if comprada else 0
