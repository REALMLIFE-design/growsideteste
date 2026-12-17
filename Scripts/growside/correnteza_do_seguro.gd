class_name CorrentezaDoSeguro
extends RefCounted

const PRECO_CORRENTEZA := 1987
const GORJETA_CORRENTEZA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CORRENTEZA)
	comprada = true

static func gorjeta_correnteza() -> int:
	return GORJETA_CORRENTEZA if comprada else 0
