class_name ResfriadorDeIogurteDoAdega
extends RefCounted

## Fatia 3961: Resfriador de Iogurte da Adega, O resfriador de iogurte da adega mantinha os produtos frescos..

const PRECO_IOGURTE := 9624
const GORJETA_IOGURTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_IOGURTE)
	comprada = true

static func gorjeta_iogurte() -> int:
	return GORJETA_IOGURTE if comprada else 0
