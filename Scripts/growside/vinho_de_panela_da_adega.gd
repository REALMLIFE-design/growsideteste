class_name VinhoDePanelaDaAdega
extends RefCounted

## Fatia 2035: o vinho de panela da adega esquentou a noite fria com as especiarias da receita de sempre e o fregues que sorveu o vinho de panela da adega e cada visita rendia prata

const PRECO_VINHOPANELA := 4954
const GORJETA_VINHOPANELA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VINHOPANELA)
	comprada = true

static func gorjeta_vinhopanela() -> int:
	return GORJETA_VINHOPANELA if comprada else 0
