class_name TrezinhoDoChefao
extends RefCounted

const PRECO_TREZINHO := 2290
const GORJETA_TREZINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TREZINHO)
	comprada = true

static func gorjeta_trezinho() -> int:
	return GORJETA_TREZINHO if comprada else 0
