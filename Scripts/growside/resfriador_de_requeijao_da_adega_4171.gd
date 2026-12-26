class_name ResfriadorDeRequeijaoDaAdegaLote4171
extends RefCounted

## Fatia 4171: Resfriador de Requeijao da Adega, O resfriador de requeijao da adega foi adicionado ao jogo..

const PRECO_RESFRIADOR_DE_REQUEIJAO_DA_ADEGA := 9834
const GORJETA_RESFRIADOR_DE_REQUEIJAO_DA_ADEGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RESFRIADOR_DE_REQUEIJAO_DA_ADEGA)
	comprada = true

static func gorjeta_resfriador_de_requeijao_da_adega() -> int:
	return GORJETA_RESFRIADOR_DE_REQUEIJAO_DA_ADEGA if comprada else 0
