class_name PlacaDaCasaDaEsquina
extends RefCounted

## Fatia 1874: a placa da casa da esquina mostrava o nome da rua pintado em azul na parede e a visita que procurava a placa da casa da esquina já escutava o nome do morador na feira e cada visita rendia prata

const PRECO_placacasa := 4471
const GORJETA_placacasa := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_placacasa)
	comprada = true

static func gorjeta_placacasa() -> int:
	return GORJETA_placacasa if comprada else 0
