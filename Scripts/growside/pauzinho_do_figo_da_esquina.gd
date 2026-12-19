class_name PauzinhoDoFigoDaEsquina
extends RefCounted

## Fatia 3269: pauzinho que aponta pro rumo da carroca quando ela sai

const PRECO_PAUZINHOFIGO := 8656
const GORJETA_PAUZINHOFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PAUZINHOFIGO)
	comprada = true

static func gorjeta_pauzinhofigo() -> int:
	return GORJETA_PAUZINHOFIGO if comprada else 0
