class_name ResfriadorDeRicotaDaAdega
extends RefCounted

## Fatia 4111: Resfriador de Ricota da Adega, O resfriador de ricota da adega foi adicionado ao jogo..

const PRECO_RESFRIADOR_DE_RICOTA_DA_ADEGA := 9774
const GORJETA_RESFRIADOR_DE_RICOTA_DA_ADEGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RESFRIADOR_DE_RICOTA_DA_ADEGA)
	comprada = true

static func gorjeta_resfriador_de_ricota_da_adega() -> int:
	return GORJETA_RESFRIADOR_DE_RICOTA_DA_ADEGA if comprada else 0
