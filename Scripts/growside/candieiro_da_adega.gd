class_name CandieiroDaAdega
extends RefCounted

## Fatia 2265: candieiro da adega que iluminava o porao e cada visita rendia prata

const PRECO_CANDIEIRO := 5644
const GORJETA_CANDIEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANDIEIRO)
	comprada = true

static func gorjeta_candieiro() -> int:
	return GORJETA_CANDIEIRO if comprada else 0
