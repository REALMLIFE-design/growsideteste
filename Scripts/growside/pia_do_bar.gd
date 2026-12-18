class_name PiaDoBar
extends RefCounted

## Fatia 2228: pia do bar que lavava os copos sem parar e cada visita rendia prata

const PRECO_PIABAR := 5533
const GORJETA_PIABAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PIABAR)
	comprada = true

static func gorjeta_piabar() -> int:
	return GORJETA_PIABAR if comprada else 0
