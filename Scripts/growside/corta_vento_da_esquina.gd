class_name CortaVentoDaEsquina
extends RefCounted

## Fatia 2109: o corta vento da esquina abafeou a lombada da rua com a tela enferrujada de sempre e a visita que conversou ao pé do corta vento da esquina e cada visita rendia prata

const PRECO_CORTAVENTO := 5176
const GORJETA_CORTAVENTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CORTAVENTO)
	comprada = true

static func gorjeta_cortavento() -> int:
	return GORJETA_CORTAVENTO if comprada else 0
