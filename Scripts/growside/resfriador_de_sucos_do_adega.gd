class_name ResfriadorDeSucosDoAdega
extends RefCounted

## Fatia 3911: Resfriador de Sucos da Adega, O resfriador de sucos da adega mantinha as bebidas frescas..

const PRECO_SUCOS := 9574
const GORJETA_SUCOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SUCOS)
	comprada = true

static func gorjeta_sucos() -> int:
	return GORJETA_SUCOS if comprada else 0
