class_name MamoeiroDoQuintal
extends RefCounted

const PRECO_MAMOEIRO := 1930
const GORJETA_MAMOEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MAMOEIRO)
	comprada = true

static func gorjeta_mamoeiro() -> int:
	return GORJETA_MAMOEIRO if comprada else 0
