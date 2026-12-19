class_name RadioVelhoDoBar
extends RefCounted

## Fatia 3443: Radio velho, o radio velho no bar tocava a musica da roda e marcava o horario da saudade.

const PRECO_RADIO := 9106
const GORJETA_RADIO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RADIO)
	comprada = true

static func gorjeta_radio() -> int:
	return GORJETA_RADIO if comprada else 0
