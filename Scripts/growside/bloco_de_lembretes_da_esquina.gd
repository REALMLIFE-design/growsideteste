class_name BlocoDeLembretesDaEsquina
extends RefCounted

## Fatia 3764: Bloco de Lembretes da Esquina, O bloco de lembretes da esquina anotava as tarefas da banca..

const PRECO_LEMBRETES := 9427
const GORJETA_LEMBRETES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LEMBRETES)
	comprada = true

static func gorjeta_lembretes() -> int:
	return GORJETA_LEMBRETES if comprada else 0
