class_name AbreLatasDoBar
extends RefCounted

## Fatia 2558: O abre latas do bar, de cabo de madeira polido de tanto uso, que ja abriu cerveja e conversa no mesmo bico.

const PRECO_abrelatas := 6523
const GORJETA_abrelatas := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_abrelatas)
	comprada = true

static func gorjeta_abrelatas() -> int:
	return GORJETA_abrelatas if comprada else 0
