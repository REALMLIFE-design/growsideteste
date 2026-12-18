class_name PeneiraDoCaldoDoBar
extends RefCounted

## Fatia 3178: peneira que deixa o caldo do tio liso ate a ultima xicara

const PRECO_PENEIRACALDO := 8383
const GORJETA_PENEIRACALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PENEIRACALDO)
	comprada = true

static func gorjeta_peneiracaldo() -> int:
	return GORJETA_PENEIRACALDO if comprada else 0
