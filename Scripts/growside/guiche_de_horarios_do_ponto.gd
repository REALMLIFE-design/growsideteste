class_name GuicheDeHorariosDoPonto
extends RefCounted

## Fatia 3904: Guiche de Horarios do Ponto, O guiche de horarios do ponto exibia os horarios dos onibus..

const PRECO_HORARIOS_3904 := 9567
const GORJETA_HORARIOS_3904 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_HORARIOS_3904)
	comprada = true

static func gorjeta_horarios_3904() -> int:
	return GORJETA_HORARIOS_3904 if comprada else 0
