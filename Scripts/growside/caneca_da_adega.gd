class_name CanecaDaAdega
extends RefCounted

## Fatia 1625: a caneca da adega media a dose do freguês de sempre no balcão e o fregues que recebia a caneca cheia brindava com a dona da casa e cada visita rendia prata

const PRECO_caneca := 3724
const GORJETA_caneca := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_caneca)
	comprada = true

static func gorjeta_caneca() -> int:
	return GORJETA_caneca if comprada else 0
