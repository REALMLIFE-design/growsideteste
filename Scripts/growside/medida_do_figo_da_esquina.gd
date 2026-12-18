class_name MedidaDoFigoDaEsquina
extends RefCounted

## Fatia 3249: lata recortada que serve de medida exata do figo

const PRECO_MEDIDAFIGO := 8596
const GORJETA_MEDIDAFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MEDIDAFIGO)
	comprada = true

static func gorjeta_medidafigo() -> int:
	return GORJETA_MEDIDAFIGO if comprada else 0
