class_name AgendaDaEsquina
extends RefCounted

## Fatia 3694: Agenda da Esquina, A agenda da esquina anotava os compromissos da banca e da visita..

const PRECO_ANOTACOES := 9357
const GORJETA_ANOTACOES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ANOTACOES)
	comprada = true

static func gorjeta_anotacoes() -> int:
	return GORJETA_ANOTACOES if comprada else 0
