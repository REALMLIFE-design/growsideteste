class_name SinucaDeLataDoBar
extends RefCounted

## Fatia 1328: a sinuca de lata no canto do bar era o passatempo da espera e a visita que fazia a cobra subir ganhava a vez na mesa de sinuca de verdade e cada visita rendia prata

const PRECO_SINUCA := 2833
const GORJETA_SINUCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SINUCA)
	comprada = true

static func gorjeta_sinuca() -> int:
	return GORJETA_SINUCA if comprada else 0
