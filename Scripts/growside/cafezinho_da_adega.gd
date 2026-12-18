class_name CafezinhoDaAdega
extends RefCounted

## Fatia 1825: o cafezinho da adega passava na coador de pano do fundo e o fregues que aceitava o cafezinho da adega ficava a tarde no balcão e cada visita rendia prata

const PRECO_cafezinho := 4324
const GORJETA_cafezinho := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cafezinho)
	comprada = true

static func gorjeta_cafezinho() -> int:
	return GORJETA_cafezinho if comprada else 0
