class_name LousaDeLembretesDaEsquina
extends RefCounted

## Fatia 3844: Lousa de Lembretes da Esquina, A lousa de lembretes da esquina exibia os recados da banca com giz..

const PRECO_LEMBRETES := 9507
const GORJETA_LEMBRETES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LEMBRETES)
	comprada = true

static func gorjeta_lembretes() -> int:
	return GORJETA_LEMBRETES if comprada else 0
