class_name PipaDoDestiladoDaAdega
extends RefCounted

## Fatia 2050: a pipa do destilado da adega envelheceu a aguardente da casa com a tora escura de sempre e o fregues que provou a dose da pipa do destilado da adega e cada visita rendia prata

const PRECO_PIPADESTILADO := 4999
const GORJETA_PIPADESTILADO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PIPADESTILADO)
	comprada = true

static func gorjeta_pipadestilado() -> int:
	return GORJETA_PIPADESTILADO if comprada else 0
