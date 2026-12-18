class_name RodoDoQuintal
extends RefCounted

## Fatia 2396: Rodo encostado na parede do quintal e cada visita rendia prata

const PRECO_rodo := 6037
const GORJETA_rodo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_rodo)
	comprada = true

static func gorjeta_rodo() -> int:
	return GORJETA_rodo if comprada else 0
