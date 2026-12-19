class_name RadioDaCozinhaDoBar
extends RefCounted

## Fatia 3556: Radio da cozinha, o radio da cozinha do bar tocava a musica do almoco e animava a roda.

const PRECO_RADIO := 9219
const GORJETA_RADIO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RADIO)
	comprada = true

static func gorjeta_radio() -> int:
	return GORJETA_RADIO if comprada else 0
