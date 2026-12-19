class_name ResfriadorDeManteigaDaAdega
extends RefCounted

## Fatia 4101: Resfriador de Manteiga da Adega, O resfriador de manteiga da adega foi adicionado ao jogo..

const PRECO_RESFRIADOR_DE_MANTEIGA_DA_ADEGA := 9764
const GORJETA_RESFRIADOR_DE_MANTEIGA_DA_ADEGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RESFRIADOR_DE_MANTEIGA_DA_ADEGA)
	comprada = true

static func gorjeta_resfriador_de_manteiga_da_adega() -> int:
	return GORJETA_RESFRIADOR_DE_MANTEIGA_DA_ADEGA if comprada else 0
