class_name TravessaDoFigoDaEsquina
extends RefCounted

## Fatia 3344: A travessa de madeira da banca do figo, que atravessa a mesa e divide o doce do quase doce.

const PRECO_TRAVESSAFIGO := 8881
const GORJETA_TRAVESSAFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TRAVESSAFIGO)
	comprada = true

static func gorjeta_travessafigo() -> int:
	return GORJETA_TRAVESSAFIGO if comprada else 0
