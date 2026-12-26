class_name ResfriadorDeNataDaAdegaLote4161
extends RefCounted

## Fatia 4161: Resfriador de Nata da Adega, O resfriador de nata da adega foi adicionado ao jogo..

const PRECO_RESFRIADOR_DE_NATA_DA_ADEGA := 9824
const GORJETA_RESFRIADOR_DE_NATA_DA_ADEGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RESFRIADOR_DE_NATA_DA_ADEGA)
	comprada = true

static func gorjeta_resfriador_de_nata_da_adega() -> int:
	return GORJETA_RESFRIADOR_DE_NATA_DA_ADEGA if comprada else 0
