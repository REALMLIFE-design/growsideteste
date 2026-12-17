class_name TrinchetaDoEventos
extends RefCounted

const PRECO_TRINCHETA := 1840
const GORJETA_TRINCHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TRINCHETA)
	comprada = true

static func gorjeta_trincheta() -> int:
	return GORJETA_TRINCHETA if comprada else 0
