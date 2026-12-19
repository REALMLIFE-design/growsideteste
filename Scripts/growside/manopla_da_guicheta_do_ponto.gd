class_name ManoplaDaGuichetaDoPonto
extends RefCounted

## Fatia 3367: A manopla redonda da guicheta do ponto, madeira polida pela mao do dono em cada fechamento.

const PRECO_MANOPLAGUICHETA := 8950
const GORJETA_MANOPLAGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MANOPLAGUICHETA)
	comprada = true

static func gorjeta_manoplaguicheta() -> int:
	return GORJETA_MANOPLAGUICHETA if comprada else 0
