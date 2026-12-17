class_name ChicoteDoChefao
extends RefCounted

const PRECO_CHICOTE := 2041
const GORJETA_CHICOTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHICOTE)
	comprada = true

static func gorjeta_chicote() -> int:
	return GORJETA_CHICOTE if comprada else 0
