class_name CometaDaSorte
extends RefCounted

const PRECO_COMETA := 2179
const GORJETA_COMETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COMETA)
	comprada = true

static func gorjeta_cometa() -> int:
	return GORJETA_COMETA if comprada else 0
