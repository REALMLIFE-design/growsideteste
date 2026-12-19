class_name RetratoDaGuichetaDoPonto
extends RefCounted

## Fatia 3267: retrato amarelado da primeira guicheta pregado atrás da janela

const PRECO_RETRATOGUICHETA := 8650
const GORJETA_RETRATOGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RETRATOGUICHETA)
	comprada = true

static func gorjeta_retratoguicheta() -> int:
	return GORJETA_RETRATOGUICHETA if comprada else 0
