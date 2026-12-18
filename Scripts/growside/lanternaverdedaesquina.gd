class_name LanternaVerdeDaEsquina
extends RefCounted

## Fatia 1240: a lanterna verde no poste da esquina acendia a noite e virava ponto de encontro de quem voltava tarde e cada visita rendia prata

const PRECO_LAMPADA := 2581
const GORJETA_LAMPADA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LAMPADA)
	comprada = true

static func gorjeta_lampada() -> int:
	return GORJETA_LAMPADA if comprada else 0
