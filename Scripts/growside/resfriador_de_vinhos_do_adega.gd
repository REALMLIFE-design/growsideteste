class_name ResfriadorDeVinhosDoAdega
extends RefCounted

## Fatia 3891: Resfriador de Vinhos da Adega, O resfriador de vinhos da adega mantinha as garrafas frias..

const PRECO_RESFRIADOR_VINHOS := 9554
const GORJETA_RESFRIADOR_VINHOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RESFRIADOR_VINHOS)
	comprada = true

static func gorjeta_resfriador_vinhos() -> int:
	return GORJETA_RESFRIADOR_VINHOS if comprada else 0
