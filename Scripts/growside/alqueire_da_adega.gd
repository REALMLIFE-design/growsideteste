class_name AlqueireDaAdega
extends RefCounted

const PRECO_ALQUEIRE := 1861
const GORJETA_ALQUEIRE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ALQUEIRE)
	comprada = true

static func gorjeta_alqueire() -> int:
	return GORJETA_ALQUEIRE if comprada else 0
