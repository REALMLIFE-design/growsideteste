class_name GuicheDeHorarioDoPonto
extends RefCounted

## Fatia 3934: Guiche de Horario do Ponto, O guiche de horario do ponto exibia os proximos onibus..

const PRECO_HORARIO_PONTO := 9597
const GORJETA_HORARIO_PONTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_HORARIO_PONTO)
	comprada = true

static func gorjeta_horario_ponto() -> int:
	return GORJETA_HORARIO_PONTO if comprada else 0
