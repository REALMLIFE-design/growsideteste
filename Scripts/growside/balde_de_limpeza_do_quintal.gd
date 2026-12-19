class_name BaldeDeLimpezaDoQuintal
extends RefCounted

## Fatia 3555: Balde de limpeza, o balde de limpeza no quintal lavava a calcada e deixava o quintal limpo.

const PRECO_LIMPEZA := 9218
const GORJETA_LIMPEZA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIMPEZA)
	comprada = true

static func gorjeta_limpeza() -> int:
	return GORJETA_LIMPEZA if comprada else 0
