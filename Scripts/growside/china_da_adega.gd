class_name ChinaDaAdega
extends RefCounted

## Fatia 1875: a chinela da adega rangia no piso do porão entre os barris e o caixeiro que calçava a chinela da adega subia a escada com a caixa no ombro e cada visita rendia prata

const PRECO_china := 4474
const GORJETA_china := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_china)
	comprada = true

static func gorjeta_china() -> int:
	return GORJETA_china if comprada else 0
