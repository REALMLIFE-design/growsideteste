class_name EspelhoDeMaoDoPonto
extends RefCounted

## Fatia 2382: Espelho de mao na gaveta do ponto e cada visita rendia prata

const PRECO_espmao := 5995
const GORJETA_espmao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_espmao)
	comprada = true

static func gorjeta_espmao() -> int:
	return GORJETA_espmao if comprada else 0
