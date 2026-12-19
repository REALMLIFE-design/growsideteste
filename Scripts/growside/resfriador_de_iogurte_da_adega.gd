class_name ResfriadorDeIogurteDaAdega
extends RefCounted

## Fatia 4091: Resfriador de Iogurte da Adega, O resfriador de iogurte da adega foi adicionado ao jogo..

const PRECO_RESFRIADOR_DE_IOGURTE_DA_ADEGA := 9754
const GORJETA_RESFRIADOR_DE_IOGURTE_DA_ADEGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RESFRIADOR_DE_IOGURTE_DA_ADEGA)
	comprada = true

static func gorjeta_resfriador_de_iogurte_da_adega() -> int:
	return GORJETA_RESFRIADOR_DE_IOGURTE_DA_ADEGA if comprada else 0
