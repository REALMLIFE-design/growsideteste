class_name ToalhaDeMesaDoBar
extends RefCounted

## Fatia 1608: a toalha de mesa do bar cobria a mesa do baralho da noite e a visita que jogava sobre a toalha respeitava a regra da casa e cada visita rendia prata

const PRECO_toalha := 3673
const GORJETA_toalha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_toalha)
	comprada = true

static func gorjeta_toalha() -> int:
	return GORJETA_toalha if comprada else 0
