class_name TapeteDaPortaDoAdego
extends RefCounted

## Fatia 2905: o tapete da porta do adego de palha trançada limpava o po da bota do fregues e a visita que pisou o tapete da porta entrou se sentindo da casa e cada visita rendia prata

const PRECO_TAPETEPORTA := 7564
const GORJETA_TAPETEPORTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAPETEPORTA)
	comprada = true

static func gorjeta_tapeteporta() -> int:
	return GORJETA_TAPETEPORTA if comprada else 0
