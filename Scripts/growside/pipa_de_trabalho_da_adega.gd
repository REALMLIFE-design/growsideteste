class_name PipaDeTrabalhoDaAdega
extends RefCounted

## Fatia 2745: a pipa de trabalho do adego guardava o vinho da semana do pessoal da roca e a visita que provava a cuia de lapacho levava a notícia da colheita e cada visita rendia prata

const PRECO_PIPADETRABALHO := 7084
const GORJETA_PIPADETRABALHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PIPADETRABALHO)
	comprada = true

static func gorjeta_pipadetrabalho() -> int:
	return GORJETA_PIPADETRABALHO if comprada else 0
