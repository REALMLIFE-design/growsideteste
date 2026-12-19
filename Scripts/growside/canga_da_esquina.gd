class_name CangaDaEsquina
extends RefCounted

## Fatia 3670: Canga da Esquina, A canga da esquina fazia sombra na banca no calor da tarde..

const PRECO_SOMBRA := 9333
const GORJETA_SOMBRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SOMBRA)
	comprada = true

static func gorjeta_sombra() -> int:
	return GORJETA_SOMBRA if comprada else 0
