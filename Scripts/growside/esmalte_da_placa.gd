class_name EsmalteDaPlaca
extends RefCounted

const PRECO_ESMALTE := 2131
const GORJETA_ESMALTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESMALTE)
	comprada = true

static func gorjeta_esmalte() -> int:
	return GORJETA_ESMALTE if comprada else 0
