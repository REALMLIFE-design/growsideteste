class_name CestaDaMangaDaEsquina
extends RefCounted

## Fatia 3174: cesta funda onde as manga escorregam pro chao

const PRECO_CESTAMANGA := 8371
const GORJETA_CESTAMANGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CESTAMANGA)
	comprada = true

static func gorjeta_cestamanga() -> int:
	return GORJETA_CESTAMANGA if comprada else 0
