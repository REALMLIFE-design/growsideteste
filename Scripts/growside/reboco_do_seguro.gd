class_name RebocoDoSeguro
extends RefCounted

const PRECO_REBOCO := 1948
const GORJETA_REBOCO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_REBOCO)
	comprada = true

static func gorjeta_reboco() -> int:
	return GORJETA_REBOCO if comprada else 0
