class_name RadioDoQuintal
extends RefCounted

## Fatia 3504: Radio do quintal, o radio do quintal tocava a musica do almoco e animava a visita.

const PRECO_RADIO := 9167
const GORJETA_RADIO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RADIO)
	comprada = true

static func gorjeta_radio() -> int:
	return GORJETA_RADIO if comprada else 0
