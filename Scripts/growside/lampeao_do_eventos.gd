class_name LampeaoDoEventos
extends RefCounted

const PRECO_LAMPEAO := 2071
const GORJETA_LAMPEAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LAMPEAO)
	comprada = true

static func gorjeta_lampeao() -> int:
	return GORJETA_LAMPEAO if comprada else 0
