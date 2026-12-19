class_name BaldeDeLimpezaDaEsquina
extends RefCounted

## Fatia 3534: Balde de limpeza, o balde de limpeza na esquina lavava a calcada e deixava a rua limpa.

const PRECO_LIMPEZA := 9197
const GORJETA_LIMPEZA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIMPEZA)
	comprada = true

static func gorjeta_limpeza() -> int:
	return GORJETA_LIMPEZA if comprada else 0
