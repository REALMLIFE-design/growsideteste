class_name CoxoDoEventos
extends RefCounted

const PRECO_COXO := 1762
const GORJETA_COXO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COXO)
	comprada = true

static func gorjeta_coxo() -> int:
	return GORJETA_COXO if comprada else 0