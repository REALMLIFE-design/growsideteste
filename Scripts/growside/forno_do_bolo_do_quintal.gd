class_name FornoDoBoloDoQuintal
extends RefCounted

## Fatia 3436: Forno de bolo, o forno de bolo no quintal assava o bolo de fuba e cheirava a festa de domingo.

const PRECO_FORNOBOLO := 9099
const GORJETA_FORNOBOLO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORNOBOLO)
	comprada = true

static func gorjeta_fornobolo() -> int:
	return GORJETA_FORNOBOLO if comprada else 0
