class_name VentiladorDeTetoDoPonto
extends RefCounted

## Fatia 1277: o ventilador de teto com a hélice torta girava sobre as mesas do ponto e a visita sentava embaixo dele na tarde quente e ficava o dobro do tempo e cada visita rendia prata

const PRECO_VENTILADOR := 2680
const GORJETA_VENTILADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VENTILADOR)
	comprada = true

static func gorjeta_ventilador() -> int:
	return GORJETA_VENTILADOR if comprada else 0
