class_name BaldeDeLimpezaDoBar
extends RefCounted

## Fatia 3514: Balde de limpeza, o balde de limpeza no bar lavava o balcao e deixava o piso brilhando.

const PRECO_LIMPEZA := 9177
const GORJETA_LIMPEZA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIMPEZA)
	comprada = true

static func gorjeta_limpeza() -> int:
	return GORJETA_LIMPEZA if comprada else 0
