class_name PapelaoDoBarrilDoAdego
extends RefCounted

## Fatia 3210: papelao dobrado que calca o barril no piso torto do adego

const PRECO_PAPELAOBARRIL := 8479
const GORJETA_PAPELAOBARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PAPELAOBARRIL)
	comprada = true

static func gorjeta_papelaobarril() -> int:
	return GORJETA_PAPELAOBARRIL if comprada else 0
