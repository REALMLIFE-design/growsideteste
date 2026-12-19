class_name RadioDoBar
extends RefCounted

## Fatia 3535: Radio do bar, o radio do bar tocava a musica da roda e animava a visita.

const PRECO_RADIO := 9198
const GORJETA_RADIO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RADIO)
	comprada = true

static func gorjeta_radio() -> int:
	return GORJETA_RADIO if comprada else 0
