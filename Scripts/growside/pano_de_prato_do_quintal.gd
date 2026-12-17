class_name PanoDePratoDoQuintal
extends RefCounted

const PRECO_PANO_DE_PRATO := 2524
const GORJETA_PANO_DE_PRATO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PANO_DE_PRATO)
	comprada = true

static func gorjeta_quintal() -> int:
	return GORJETA_PANO_DE_PRATO if comprada else 0
