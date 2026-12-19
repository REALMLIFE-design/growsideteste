class_name FacaDoQueijoDoBar
extends RefCounted

## Fatia 3417: Faça do queijo, a faca de queijo coalho no bar fatiava o petisco da roda e abria conversa de mesa.

const PRECO_FACAQUEIJO := 9080
const GORJETA_FACAQUEIJO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FACAQUEIJO)
	comprada = true

static func gorjeta_facaqueijo() -> int:
	return GORJETA_FACAQUEIJO if comprada else 0
