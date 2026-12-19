class_name AvisoDeFeriadoDoPonto
extends RefCounted

## Fatia 2262: aviso de feriado na porta que abria fila e cada visita rendia prata

const PRECO_AVISOFERI := 5635
const GORJETA_AVISOFERI := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_AVISOFERI)
	comprada = true

static func gorjeta_avisoferi() -> int:
	return GORJETA_AVISOFERI if comprada else 0
