class_name ResfriadorDeLeiteDaAdegaLote4151
extends RefCounted

## Fatia 4151: Resfriador de Leite da Adega, O resfriador de leite da adega foi adicionado ao jogo..

const PRECO_RESFRIADOR_DE_LEITE_DA_ADEGA := 9814
const GORJETA_RESFRIADOR_DE_LEITE_DA_ADEGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RESFRIADOR_DE_LEITE_DA_ADEGA)
	comprada = true

static func gorjeta_resfriador_de_leite_da_adega() -> int:
	return GORJETA_RESFRIADOR_DE_LEITE_DA_ADEGA if comprada else 0
