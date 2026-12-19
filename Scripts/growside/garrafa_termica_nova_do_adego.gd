class_name GarrafaTermicaNovaDoAdego
extends RefCounted

## Fatia 2870: a garrafa termica nova do adego de tampa de baquelita guardava o cafe da tarde na mesa da varanda e a visita que servia o cafe na termica nova elogiava o calor da garrafa e cada visita rendia prata

const PRECO_TERMICANOVA := 7459
const GORJETA_TERMICANOVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TERMICANOVA)
	comprada = true

static func gorjeta_termicanova() -> int:
	return GORJETA_TERMICANOVA if comprada else 0
