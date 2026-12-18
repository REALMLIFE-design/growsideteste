class_name CovaDaRuculaRasteiraDoQuintal
extends RefCounted

## Fatia 3016: a cova da rucula rasteira do quintal cobria o canteiro de folha picante e a visita que colheu a rucula rasteira da cova levou o toque amargo certo na salada e cada visita rendia prata

const PRECO_COVARUCULARASTEIRA := 7897
const GORJETA_COVARUCULARASTEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVARUCULARASTEIRA)
	comprada = true

static func gorjeta_covarucularasteira() -> int:
	return GORJETA_COVARUCULARASTEIRA if comprada else 0
