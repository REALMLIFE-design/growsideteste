class_name PortaDoFornoDoBar
extends RefCounted

## Fatia 2198: a porta do forno do bar guardava o calor do pao e cada visita rendia prata

const PRECO_PORTAFORNO := 5443
const GORJETA_PORTAFORNO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTAFORNO)
	comprada = true

static func gorjeta_portaforno() -> int:
	return GORJETA_PORTAFORNO if comprada else 0
