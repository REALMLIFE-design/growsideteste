class_name ResfriadorDeQueijoDoAdegaLote4061
extends RefCounted

## Fatia 4061: Resfriador de Queijo da Adega, O resfriador de queijo da adega mantinha os produtos frescos..

const PRECO_QUEIJO_RESFRIADOR_4061 := 9724
const GORJETA_QUEIJO_RESFRIADOR_4061 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_QUEIJO_RESFRIADOR_4061)
	comprada = true

static func gorjeta_queijo_resfriador_4061() -> int:
	return GORJETA_QUEIJO_RESFRIADOR_4061 if comprada else 0
