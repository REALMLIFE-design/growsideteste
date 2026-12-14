extends Node
class_name TurnosDaCidade

## Turno da Noite: a cidade gira. Cada 3 minutos viram a chave: dia
## claro, ruas cheias de olho; madrugada, rua vazia e negocio rende
## mais (o comprador paga pelo risco). O Inicio do celular mostra o
## turno. Quem vende de dia vende volume; quem vende de madrugada
## vende caro e fica menos visivel pra ronda.

const SEGUNDOS_POR_TURNO := 180.0
const FATOR_NOITE := 1.2

static var noite := false

var _tick := 0.0

static func rotulo() -> String:
	return "madrugada" if noite else "dia"

func _process(delta: float) -> void:
	_tick += delta
	if _tick < SEGUNDOS_POR_TURNO:
		return
	_tick = 0.0
	noite = not noite
