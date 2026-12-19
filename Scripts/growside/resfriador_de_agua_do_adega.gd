class_name ResfriadorDeAguaDoAdega
extends RefCounted

## Fatia 3881: Resfriador de Agua da Adega, O resfriador de agua da adega mantinha a agua fresca para os produtos..

const PRECO_RESFRIADOR := 9544
const GORJETA_RESFRIADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RESFRIADOR)
	comprada = true

static func gorjeta_resfriador() -> int:
	return GORJETA_RESFRIADOR if comprada else 0
