class_name BaldeDeLimpezaDaCozinha
extends RefCounted

## Fatia 3524: Balde de limpeza da cozinha, o balde de limpeza da cozinha lavava a pia e deixava a cozinha brilhando.

const PRECO_LIMPEZA := 9187
const GORJETA_LIMPEZA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIMPEZA)
	comprada = true

static func gorjeta_limpeza() -> int:
	return GORJETA_LIMPEZA if comprada else 0
