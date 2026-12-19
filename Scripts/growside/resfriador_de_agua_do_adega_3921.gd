class_name ResfriadorDeAguaDoAdegaLote3921
extends RefCounted

## Fatia 3921: Resfriador de Agua da Adega, O resfriador de agua da adega mantinha a agua fresca para os produtos..

const PRECO_RESFRIADOR_AGUA := 9584
const GORJETA_RESFRIADOR_AGUA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RESFRIADOR_AGUA)
	comprada = true

static func gorjeta_resfriador_agua() -> int:
	return GORJETA_RESFRIADOR_AGUA if comprada else 0
