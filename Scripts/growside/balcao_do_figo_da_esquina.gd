class_name BalcaoDoFigoDaEsquina
extends RefCounted

## Fatia 3294: O balcao de madeira clara da banca da esquina onde os figos sao pesados e negociados.

const PRECO_BALCAOFIGO := 8731
const GORJETA_BALCAOFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALCAOFIGO)
	comprada = true

static func gorjeta_gorjeta_balcaofigo() -> int:
	return GORJETA_BALCAOFIGO if comprada else 0
