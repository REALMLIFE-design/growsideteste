class_name EspiralDeSabaoDaEsquina
extends RefCounted

## Fatia 2214: a espiral de sabao da esquina serviu a lavagem do dia e cada visita rendia prata

const PRECO_ESPIRAL := 5491
const GORJETA_ESPIRAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESPIRAL)
	comprada = true

static func gorjeta_espiral() -> int:
	return GORJETA_ESPIRAL if comprada else 0
