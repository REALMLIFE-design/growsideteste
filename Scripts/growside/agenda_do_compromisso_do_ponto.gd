class_name AgendaDoCompromissoDoPonto
extends RefCounted

## Fatia 3460: Agenda de compromissos, a agenda de compromissos no ponto anotava o horario da roda e lembava a visita.

const PRECO_AGENDA := 9123
const GORJETA_AGENDA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_AGENDA)
	comprada = true

static func gorjeta_agenda() -> int:
	return GORJETA_AGENDA if comprada else 0
