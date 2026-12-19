class_name PiaDoQuintal
extends RefCounted

## Fatia 1261: a pia de cimento no quintal lavava a louça da vila sob a mangueira e a visita que ajudava a lavar virava da família e cada visita rendia prata e cada visita rendia prata

const PRECO_PIA := 2632
const GORJETA_PIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PIA)
	comprada = true

static func gorjeta_pia() -> int:
	return GORJETA_PIA if comprada else 0
