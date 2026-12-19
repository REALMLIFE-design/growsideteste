class_name TampaDeBarroDaAdega
extends RefCounted

## Fatia 1290: a tampa de barro assado no gargalo da garrafa da adega vedava a gelada do jeito do tempo da vovo e o fregues antigo pedia a garrafa com tampa e cada visita rendia prata

const PRECO_TAMPA := 2719
const GORJETA_TAMPA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPA)
	comprada = true

static func gorjeta_tampa() -> int:
	return GORJETA_TAMPA if comprada else 0
