class_name PlacaDaRuaDaEsquina
extends RefCounted

## Fatia 1414: a placa da rua na esquina batizada com nome de santo era o endereço do coração da vila e a visita que fotografava a placa levava o CEP da saudade e cada visita rendia prata

const PRECO_PLACA := 3091
const GORJETA_PLACA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PLACA)
	comprada = true

static func gorjeta_placa() -> int:
	return GORJETA_PLACA if comprada else 0
