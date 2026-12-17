class_name SarilhoDaRifa
extends RefCounted

const PRECO_SARILHO := 2437
const GORJETA_SARILHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SARILHO)
	comprada = true

static func gorjeta_rifa() -> int:
	return GORJETA_SARILHO if comprada else 0
