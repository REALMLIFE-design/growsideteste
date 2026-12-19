class_name CovaDaBeterrabaNovaDoQuintal
extends RefCounted

## Fatia 3046: a cova da beterraba nova do quintal levantou a raça vermelha na terra fofa do canteiro e a visita que puxou a beterraba nova da cova levou o roxo da salada inteira e cada visita rendia prata

const PRECO_COVABETERRABANOVA := 7987
const GORJETA_COVABETERRABANOVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVABETERRABANOVA)
	comprada = true

static func gorjeta_covabeterrabanova() -> int:
	return GORJETA_COVABETERRABANOVA if comprada else 0
