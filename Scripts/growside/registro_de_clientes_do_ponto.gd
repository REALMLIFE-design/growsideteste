class_name RegistroDeClientesDoPonto
extends RefCounted

## Fatia 2192: o registro de clientes do ponto guardava a freguesia no cadernao e cada visita rendia prata

const PRECO_REGCLI := 5425
const GORJETA_REGCLI := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_REGCLI)
	comprada = true

static func gorjeta_regcli() -> int:
	return GORJETA_REGCLI if comprada else 0
