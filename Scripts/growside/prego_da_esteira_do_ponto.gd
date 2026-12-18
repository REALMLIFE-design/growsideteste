class_name PregoDaEsteiraDoPonto
extends RefCounted

## Fatia 2747: o prego da esteira do ponto segurava a esteira de palha meia rasgada e a visita que limpava a poeira da bota na esteira ouvia o causo do prego que o avo pregou e cada visita rendia prata

const PRECO_PREGO := 7090
const GORJETA_PREGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PREGO)
	comprada = true

static func gorjeta_prego() -> int:
	return GORJETA_PREGO if comprada else 0
