class_name DomingoDaSorte
extends RefCounted

const PRECO_DOMINGO := 2065
const GORJETA_DOMINGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_DOMINGO)
	comprada = true

static func gorjeta_domingo() -> int:
	return GORJETA_DOMINGO if comprada else 0
