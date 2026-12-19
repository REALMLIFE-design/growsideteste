class_name RadioDaCozinhaDaEsquina
extends RefCounted

## Fatia 3566: Radio da cozinha, o radio da cozinha da esquina tocava a musica do almoco e animava a banca.

const PRECO_RADIO := 9229
const GORJETA_RADIO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RADIO)
	comprada = true

static func gorjeta_radio() -> int:
	return GORJETA_RADIO if comprada else 0
