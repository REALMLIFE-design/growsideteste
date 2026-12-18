class_name GamelaDeBarroDaAdega
extends RefCounted

## Fatia 1490: a gamela de barro na mesa da adega servia a pirão do dia e a visita que raspava a gamela com a colher de pau jurava que barro dá gosto na comida e cada visita rendia prata

const PRECO_gamelabarro := 3319
const GORJETA_gamelabarro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_gamelabarro)
	comprada = true

static func gorjeta_gamelabarro() -> int:
	return GORJETA_gamelabarro if comprada else 0
