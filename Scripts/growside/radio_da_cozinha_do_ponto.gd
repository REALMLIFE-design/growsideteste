class_name RadioDaCozinhaDoPonto
extends RefCounted

## Fatia 3545: Radio da cozinha, o radio da cozinha do ponto tocava a musica do almoco e animava a visita.

const PRECO_RADIO := 9208
const GORJETA_RADIO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RADIO)
	comprada = true

static func gorjeta_radio() -> int:
	return GORJETA_RADIO if comprada else 0
