class_name RadioDaCozinhaDoQuintal
extends RefCounted

## Fatia 3485: Radio da cozinha, o radio da cozinha no quintal tocava a musica do almoco e acordava a casa.

const PRECO_RADIOCOZINHA := 9148
const GORJETA_RADIOCOZINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RADIOCOZINHA)
	comprada = true

static func gorjeta_radiocozinha() -> int:
	return GORJETA_RADIOCOZINHA if comprada else 0
