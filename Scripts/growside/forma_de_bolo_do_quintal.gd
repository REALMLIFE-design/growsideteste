class_name FormaDeBoloDoQuintal
extends RefCounted

## Fatia 3608: Forma de Bolo do Quintal, A forma de bolo do quintal assava o bolo de fuba da dona no forno a lenha..

const PRECO_BOLO := 9271
const GORJETA_BOLO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BOLO)
	comprada = true

static func gorjeta_bolo() -> int:
	return GORJETA_BOLO if comprada else 0
