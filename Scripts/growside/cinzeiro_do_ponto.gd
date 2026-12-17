class_name CinzeiroDoPonto
extends RefCounted

const PRECO_CINZEIRO := 2539
const GORJETA_CINZEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CINZEIRO)
	comprada = true

static func gorjeta_ponto() -> int:
	return GORJETA_CINZEIRO if comprada else 0
