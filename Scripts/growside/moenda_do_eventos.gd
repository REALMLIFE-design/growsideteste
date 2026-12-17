class_name MoendaDoEventos
extends RefCounted

const PRECO_MOENDA := 1603
const GORJETA_MOENDA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOENDA)
	comprada = true

static func gorjeta_moenda() -> int:
	return GORJETA_MOENDA if comprada else 0
