class_name PortaVassouraDoPonto
extends RefCounted

## Fatia 1507: o porta-vassoura atrás da porta do ponto guardava a vassoura do fim de tarde e a visita que via a vassoura de pé sabia que a casa tava sempre varrida e cada visita rendia prata

const PRECO_portavassoura := 3370
const GORJETA_portavassoura := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_portavassoura)
	comprada = true

static func gorjeta_portavassoura() -> int:
	return GORJETA_portavassoura if comprada else 0
