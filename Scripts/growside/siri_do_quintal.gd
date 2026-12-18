class_name SiriDoQuintal
extends RefCounted

## Fatia 1906: o siri do quintal apareceu na lama da chuva perto da lagoa do fundo e a molecada que achou o siri do quintal soltou na água antes do almoço e cada visita rendia prata

const PRECO_siri := 4567
const GORJETA_siri := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_siri)
	comprada = true

static func gorjeta_siri() -> int:
	return GORJETA_siri if comprada else 0
