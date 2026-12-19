class_name CinzeiroDoAdega
extends RefCounted

## Fatia 3621: Cinzeiro da Adega, O cinzeiro da adega recolhia as pontas de cigarro do salao..

const PRECO_CINZERO := 9284
const GORJETA_CINZERO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CINZERO)
	comprada = true

static func gorjeta_cinzero() -> int:
	return GORJETA_CINZERO if comprada else 0
