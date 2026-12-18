class_name BalcaoDeMarmoreDoPonto
extends RefCounted

## Fatia 1967: o balcao de marmore do ponto refrescava o copo da tarde com a pedra fria de sempre e o fregues que encostava o cotovelo no balcao de marmore do ponto ficava no papo ate o giradisco pedir pausa e cada visita rendia prata

const PRECO_BALCAOMARMORE := 4750
const GORJETA_BALCAOMARMORE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALCAOMARMORE)
	comprada = true

static func gorjeta_balcaomarmore() -> int:
	return GORJETA_BALCAOMARMORE if comprada else 0
