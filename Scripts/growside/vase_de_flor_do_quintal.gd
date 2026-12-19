class_name VaseDeFlorDoQuintal
extends RefCounted

## Fatia 3474: Vase de flor, o vase de flor no quintal coloria a mesa da casa e cheirava jardim.

const PRECO_VASE := 9137
const GORJETA_VASE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VASE)
	comprada = true

static func gorjeta_vase() -> int:
	return GORJETA_VASE if comprada else 0
