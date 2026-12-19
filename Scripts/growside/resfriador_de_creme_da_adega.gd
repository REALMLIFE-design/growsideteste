class_name ResfriadorDeCremeDaAdega
extends RefCounted

## Fatia 4121: Resfriador de Creme da Adega, O resfriador de creme da adega foi adicionado ao jogo..

const PRECO_RESFRIADOR_DE_CREME_DA_ADEGA := 9784
const GORJETA_RESFRIADOR_DE_CREME_DA_ADEGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RESFRIADOR_DE_CREME_DA_ADEGA)
	comprada = true

static func gorjeta_resfriador_de_creme_da_adega() -> int:
	return GORJETA_RESFRIADOR_DE_CREME_DA_ADEGA if comprada else 0
