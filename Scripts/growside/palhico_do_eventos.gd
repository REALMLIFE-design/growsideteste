class_name PalhicoDoEventos
extends RefCounted

const PRECO_PALHICO := 1642
const GORJETA_PALHICO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PALHICO)
	comprada = true

static func gorjeta_palhico() -> int:
	return GORJETA_PALHICO if comprada else 0
