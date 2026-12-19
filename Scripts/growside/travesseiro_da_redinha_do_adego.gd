class_name TravesseiroDaRedinhaDoAdego
extends RefCounted

## Fatia 2820: o travesseiro da redinha do adego amaciava a rede do cochilo da tarde e a visita que cochilava na redinha do adego acordava com o cafezinho pronto e cada visita rendia prata

const PRECO_TRAVESSEIRO := 7309
const GORJETA_TRAVESSEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TRAVESSEIRO)
	comprada = true

static func gorjeta_travesseiro() -> int:
	return GORJETA_TRAVESSEIRO if comprada else 0
