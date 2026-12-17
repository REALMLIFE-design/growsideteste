class_name BerimbauzinhoDoEventos
extends RefCounted

const PRECO_BERIMBAUZINHO := 2284
const GORJETA_BERIMBAUZINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BERIMBAUZINHO)
	comprada = true

static func gorjeta_berimbauzinho() -> int:
	return GORJETA_BERIMBAUZINHO if comprada else 0
