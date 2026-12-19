class_name ResfriadorDeQueijosDoAdega
extends RefCounted

## Fatia 3941: Resfriador de Queijos da Adega, O resfriador de queijos da adega mantinha os produtos frescos..

const PRECO_QUEIJOS_RESFRIADOR := 9604
const GORJETA_QUEIJOS_RESFRIADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_QUEIJOS_RESFRIADOR)
	comprada = true

static func gorjeta_queijos_resfriador() -> int:
	return GORJETA_QUEIJOS_RESFRIADOR if comprada else 0
