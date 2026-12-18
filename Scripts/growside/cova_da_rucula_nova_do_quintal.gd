class_name CovaDaRuculaNovaDoQuintal
extends RefCounted

## Fatia 3101: a cova da rucula nova do quintal levantou a folha picadinha na terra arejada da semana e a visita que colheu a rucula nova da cova montou a salada picante do almoco e cada visita rendia prata

const PRECO_COVARUCULANOVA := 8152
const GORJETA_COVARUCULANOVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVARUCULANOVA)
	comprada = true

static func gorjeta_covaruculanova() -> int:
	return GORJETA_COVARUCULANOVA if comprada else 0
