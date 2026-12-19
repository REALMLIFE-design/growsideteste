class_name EspelhoDeTrafeDaEsquina
extends RefCounted

## Fatia 2189: o espelho de trafe da esquina arrumava o motorista no dia de sempre e cada visita rendia prata

const PRECO_ESPTRAFE := 5416
const GORJETA_ESPTRAFE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESPTRAFE)
	comprada = true

static func gorjeta_esptrafe() -> int:
	return GORJETA_ESPTRAFE if comprada else 0
