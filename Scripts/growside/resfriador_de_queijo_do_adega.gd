class_name ResfriadorDeQueijoDoAdega
extends RefCounted

## Fatia 4021: Resfriador de Queijo da Adega, O resfriador de queijo da adega mantinha os produtos frescos..

const PRECO_QUEIJO_RESFRIADOR := 9684
const GORJETA_QUEIJO_RESFRIADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_QUEIJO_RESFRIADOR)
	comprada = true

static func gorjeta_queijo_resfriador() -> int:
	return GORJETA_QUEIJO_RESFRIADOR if comprada else 0
