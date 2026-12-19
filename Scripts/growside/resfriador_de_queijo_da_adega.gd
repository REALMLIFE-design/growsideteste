class_name ResfriadorDeQueijoDaAdega
extends RefCounted

## Fatia 4081: Resfriador de Queijo da Adega, O resfriador de queijo da adega foi adicionado ao jogo..

const PRECO_RESFRIADOR_DE_QUEIJO_DA_ADEGA := 9744
const GORJETA_RESFRIADOR_DE_QUEIJO_DA_ADEGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RESFRIADOR_DE_QUEIJO_DA_ADEGA)
	comprada = true

static func gorjeta_resfriador_de_queijo_da_adega() -> int:
	return GORJETA_RESFRIADOR_DE_QUEIJO_DA_ADEGA if comprada else 0
