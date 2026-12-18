class_name CestoDePaoDoBar
extends RefCounted

## Fatia 2673: o cesto de pao do bar de vime gasto, cheio de paozinho quente que chegava antes da primeira cerveja

const PRECO_CESTOPAO := 6868
const GORJETA_CESTOPAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CESTOPAO)
	comprada = true

static func gorjeta_cestopao() -> int:
	return GORJETA_CESTOPAO if comprada else 0
