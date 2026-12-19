class_name ResfriadorDeIogurteDaAdegaLote4141
extends RefCounted

## Fatia 4141: Resfriador de Iogurte da Adega, O resfriador de iogurte da adega foi adicionado ao jogo..

const PRECO_RESFRIADOR_DE_IOGURTE_DA_ADEGA_4141 := 9804
const GORJETA_RESFRIADOR_DE_IOGURTE_DA_ADEGA_4141 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RESFRIADOR_DE_IOGURTE_DA_ADEGA_4141)
	comprada = true

static func gorjeta_resfriador_de_iogurte_da_adega_4141() -> int:
	return GORJETA_RESFRIADOR_DE_IOGURTE_DA_ADEGA_4141 if comprada else 0
