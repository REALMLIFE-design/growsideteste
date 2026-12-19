class_name MesaDoFigoDaEsquina
extends RefCounted

## Fatia 3189: mesinha baixa onde o figo e pesado na frente do fregues

const PRECO_MESAFIGO := 8416
const GORJETA_MESAFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MESAFIGO)
	comprada = true

static func gorjeta_mesafigo() -> int:
	return GORJETA_MESAFIGO if comprada else 0
