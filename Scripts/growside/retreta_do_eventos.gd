class_name RetretaDoEventos
extends RefCounted

const PRECO_RETRETA := 1918
const GORJETA_RETRETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RETRETA)
	comprada = true

static func gorjeta_retreta() -> int:
	return GORJETA_RETRETA if comprada else 0
