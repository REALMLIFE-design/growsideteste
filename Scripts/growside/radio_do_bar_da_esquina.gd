class_name RadioDoBarDaEsquina
extends RefCounted

## Fatia 3515: Radio do bar, o radio do bar da esquina tocava a musica da banca e animava a rua.

const PRECO_RADIO := 9178
const GORJETA_RADIO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RADIO)
	comprada = true

static func gorjeta_radio() -> int:
	return GORJETA_RADIO if comprada else 0
