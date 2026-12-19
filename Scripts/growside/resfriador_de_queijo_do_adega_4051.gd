class_name ResfriadorDeQueijoDoAdegaLote4051
extends RefCounted

## Fatia 4051: Resfriador de Queijo da Adega, O resfriador de queijo da adega mantinha os produtos frescos..

const PRECO_QUEIJO_RESFRIADOR_4051 := 9714
const GORJETA_QUEIJO_RESFRIADOR_4051 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_QUEIJO_RESFRIADOR_4051)
	comprada = true

static func gorjeta_queijo_resfriador_4051() -> int:
	return GORJETA_QUEIJO_RESFRIADOR_4051 if comprada else 0
