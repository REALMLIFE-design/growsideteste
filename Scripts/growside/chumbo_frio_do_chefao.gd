class_name ChumboFrioDoChefao
extends RefCounted

const PRECO_CHUMBO_FRIO := 2002
const GORJETA_CHUMBO_FRIO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHUMBO_FRIO)
	comprada = true

static func gorjeta_chumbo_frio() -> int:
	return GORJETA_CHUMBO_FRIO if comprada else 0
