class_name ChiripaDaSede
extends RefCounted

const PRECO_CHIRIPA := 1894
const GORJETA_CHIRIPA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHIRIPA)
	comprada = true

static func gorjeta_chiripa() -> int:
	return GORJETA_CHIRIPA if comprada else 0
