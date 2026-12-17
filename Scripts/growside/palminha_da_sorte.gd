class_name PalminhaDaSorte
extends RefCounted

const PRECO_PALMINHA := 2389
const GORJETA_PALMINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PALMINHA)
	comprada = true

static func gorjeta_sorte() -> int:
	return GORJETA_PALMINHA if comprada else 0
