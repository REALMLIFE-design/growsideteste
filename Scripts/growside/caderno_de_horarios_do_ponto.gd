class_name CadernoDeHorariosDoPonto
extends RefCounted

## Fatia 3500: Caderno de horarios, o caderno de horarios no ponto anotava os horarios da roda e lembrou a visita.

const PRECO_HORARIOS := 9163
const GORJETA_HORARIOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_HORARIOS)
	comprada = true

static func gorjeta_horarios() -> int:
	return GORJETA_HORARIOS if comprada else 0
