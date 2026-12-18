class_name PlaquinhaDeHorarioDoPonto
extends RefCounted

## Fatia 2287: plaquinha de horario que abria com o sol e cada visita rendia prata

const PRECO_PLAHO := 5710
const GORJETA_PLAHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PLAHO)
	comprada = true

static func gorjeta_plaho() -> int:
	return GORJETA_PLAHO if comprada else 0
