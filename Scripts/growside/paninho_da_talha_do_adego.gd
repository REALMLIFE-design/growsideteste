class_name PaninhoDaTalhaDoAdego
extends RefCounted

## Fatia 3060: o paninho da talha do adego de trapo limpo cobria o bocal contra a mosca da tarde e a visita que ajustou o paninho da talha protegeu o vinho da casa mais um dia e cada visita rendia prata

const PRECO_PANINHOTALHA := 8029
const GORJETA_PANINHOTALHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PANINHOTALHA)
	comprada = true

static func gorjeta_paninhotalha() -> int:
	return GORJETA_PANINHOTALHA if comprada else 0
