class_name ResfriadorDeIogurteDoAdegaLote4031
extends RefCounted

## Fatia 4031: Resfriador de Iogurte da Adega, O resfriador de iogurte da adega mantinha os produtos frescos..

const PRECO_IOGURTE_RESFRIADOR_4031 := 9694
const GORJETA_IOGURTE_RESFRIADOR_4031 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_IOGURTE_RESFRIADOR_4031)
	comprada = true

static func gorjeta_iogurte_resfriador_4031() -> int:
	return GORJETA_IOGURTE_RESFRIADOR_4031 if comprada else 0
