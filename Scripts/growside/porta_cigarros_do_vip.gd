class_name PortaCigarrosDoVip
extends RefCounted

const PRECO_PORTA_CIGARROS := 2221
const GORJETA_PORTA_CIGARROS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTA_CIGARROS)
	comprada = true

static func gorjeta_porta_cigarros() -> int:
	return GORJETA_PORTA_CIGARROS if comprada else 0
