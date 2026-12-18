class_name PorteiraDoQuintal
extends RefCounted

## Fatia 2296: porteira do quintal que rangia de saudade e cada visita rendia prata

const PRECO_PORTEIRA := 5737
const GORJETA_PORTEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTEIRA)
	comprada = true

static func gorjeta_porteira() -> int:
	return GORJETA_PORTEIRA if comprada else 0
