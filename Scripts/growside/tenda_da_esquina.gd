class_name TendaDaEsquina
extends RefCounted

## Fatia 3640: Tenda da Esquina, A tenda da esquina protegia a banca do sol forte do meio dia..

const PRECO_TENDA := 9303
const GORJETA_TENDA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TENDA)
	comprada = true

static func gorjeta_tenda() -> int:
	return GORJETA_TENDA if comprada else 0
