class_name CampainhaDoPortaoDoQuintal
extends RefCounted

## Fatia 2616: campainha de corda no portao que range na hora errada

const PRECO_CAMPAPORTAO := 6697
const GORJETA_CAMPAPORTAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAMPAPORTAO)
	comprada = true

static func gorjeta_campaportao() -> int:
	return GORJETA_CAMPAPORTAO if comprada else 0
