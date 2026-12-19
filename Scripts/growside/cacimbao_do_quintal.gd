class_name CacimbaoDoQuintal
extends RefCounted

## Fatia 2366: cacimbao do quintal dava agua doce e cada visita rendia prata

const PRECO_CACIMBAO := 5947
const GORJETA_CACIMBAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CACIMBAO)
	comprada = true

static func gorjeta_cacimbao() -> int:
	return GORJETA_CACIMBAO if comprada else 0
