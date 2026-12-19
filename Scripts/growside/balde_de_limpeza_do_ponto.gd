class_name BaldeDeLimpezaDoPonto
extends RefCounted

## Fatia 3544: Balde de limpeza, o balde de limpeza no ponto lavava o balcao e deixava o piso brilhando.

const PRECO_LIMPEZA := 9207
const GORJETA_LIMPEZA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIMPEZA)
	comprada = true

static func gorjeta_limpeza() -> int:
	return GORJETA_LIMPEZA if comprada else 0
