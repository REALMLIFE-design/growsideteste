class_name RosquinhaDaAdega
extends RefCounted

const PRECO_ROSQUINHA := 2533
const GORJETA_ROSQUINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ROSQUINHA)
	comprada = true

static func gorjeta_adega() -> int:
	return GORJETA_ROSQUINHA if comprada else 0
