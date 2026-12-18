class_name TapeteDaVarandaDoAdego
extends RefCounted

## Fatia 2780: o tapete da varanda do adego era tear de trapo da dona do adego e a visita que pisava no tapete da varanda sentava pra ver o sol se pôr e cada visita rendia prata

const PRECO_TAPETEVARANDA := 7189
const GORJETA_TAPETEVARANDA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAPETEVARANDA)
	comprada = true

static func gorjeta_tapetevaranda() -> int:
	return GORJETA_TAPETEVARANDA if comprada else 0
