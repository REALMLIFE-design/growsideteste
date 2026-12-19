class_name PrateleiraDeCopoDoBar
extends RefCounted

## Fatia 2643: a prateleira de copo em cima do balcao do bar, copo empilhado brilhando quando o sol batia na tarde

const PRECO_PRATCOPO := 6778
const GORJETA_PRATCOPO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRATCOPO)
	comprada = true

static func gorjeta_pratcopo() -> int:
	return GORJETA_PRATCOPO if comprada else 0
