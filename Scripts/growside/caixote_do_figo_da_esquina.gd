class_name CaixoteDoFigoDaEsquina
extends RefCounted

## Fatia 3169: caixote de figo que chega molhado de orvalho

const PRECO_CAIXOTEFIGO := 8356
const GORJETA_CAIXOTEFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXOTEFIGO)
	comprada = true

static func gorjeta_caixotefigo() -> int:
	return GORJETA_CAIXOTEFIGO if comprada else 0
