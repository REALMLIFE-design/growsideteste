class_name TalhaDoAdego
extends RefCounted

## Fatia 2850: a talha do adego de barro grande guardava o vinho da festa da colheita no porão e a visita que espiava na talha do adego levava o cheiro do vinho do ano passado e cada visita rendia prata

const PRECO_TALHA := 7399
const GORJETA_TALHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TALHA)
	comprada = true

static func gorjeta_talha() -> int:
	return GORJETA_TALHA if comprada else 0
