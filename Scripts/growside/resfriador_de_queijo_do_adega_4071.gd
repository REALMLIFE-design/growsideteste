class_name ResfriadorDeQueijoDoAdegaLote4071
extends RefCounted

## Fatia 4071: Resfriador de Queijo da Adega, O resfriador de queijo da adega mantinha os produtos frescos..

const PRECO_QUEIJO_RESFRIADOR_4071 := 9734
const GORJETA_QUEIJO_RESFRIADOR_4071 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_QUEIJO_RESFRIADOR_4071)
	comprada = true

static func gorjeta_queijo_resfriador_4071() -> int:
	return GORJETA_QUEIJO_RESFRIADOR_4071 if comprada else 0
