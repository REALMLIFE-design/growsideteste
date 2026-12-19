class_name CofreDoTrocoDoBar
extends RefCounted

## Fatia 1558: o cofre do troco do bar guardava a moeda da rodada do fim de semana e a visita que ouvia o tilintar do cofre já pedia a conta fiada e cada visita rendia prata

const PRECO_cofre := 3523
const GORJETA_cofre := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cofre)
	comprada = true

static func gorjeta_cofre() -> int:
	return GORJETA_cofre if comprada else 0
