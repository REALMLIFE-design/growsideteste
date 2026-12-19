class_name CarretelDeFioDoQuintal
extends RefCounted

## Fatia 2561: O carretel de fio do quintal, guardado dentro da lata de biscoito, que emenda cerol, roupa e pareceu.

const PRECO_carrefio := 6532
const GORJETA_carrefio := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_carrefio)
	comprada = true

static func gorjeta_carrefio() -> int:
	return GORJETA_carrefio if comprada else 0
