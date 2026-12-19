class_name ResfriadorDeQueijoDaAdegaLote4131
extends RefCounted

## Fatia 4131: Resfriador de Queijo da Adega, O resfriador de queijo da adega foi adicionado ao jogo..

const PRECO_RESFRIADOR_DE_QUEIJO_DA_ADEGA_4131 := 9794
const GORJETA_RESFRIADOR_DE_QUEIJO_DA_ADEGA_4131 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RESFRIADOR_DE_QUEIJO_DA_ADEGA_4131)
	comprada = true

static func gorjeta_resfriador_de_queijo_da_adega_4131() -> int:
	return GORJETA_RESFRIADOR_DE_QUEIJO_DA_ADEGA_4131 if comprada else 0
