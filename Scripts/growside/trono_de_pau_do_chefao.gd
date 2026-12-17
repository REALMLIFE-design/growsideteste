class_name TronoDePauDoChefao
extends RefCounted

const PRECO_TRONO_DE_PAU := 2260
const GORJETA_TRONO_DE_PAU := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TRONO_DE_PAU)
	comprada = true

static func gorjeta_trono_de_pau() -> int:
	return GORJETA_TRONO_DE_PAU if comprada else 0
