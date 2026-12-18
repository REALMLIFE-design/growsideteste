class_name PortaCanetaDoBar
extends RefCounted

## Fatia 2318: porta caneta anotava a conta na hora e cada visita rendia prata

const PRECO_PORTACAN := 5803
const GORJETA_PORTACAN := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTACAN)
	comprada = true

static func gorjeta_portacan() -> int:
	return GORJETA_PORTACAN if comprada else 0
