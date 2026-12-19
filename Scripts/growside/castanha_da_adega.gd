class_name CastanhaDaAdega
extends RefCounted

## Fatia 1810: a castanha da adega torrava na panela da entrada e o fregues que descascava a castanha da adega alongava a conversa com a dose e cada visita rendia prata

const PRECO_castanha := 4279
const GORJETA_castanha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_castanha)
	comprada = true

static func gorjeta_castanha() -> int:
	return GORJETA_castanha if comprada else 0
