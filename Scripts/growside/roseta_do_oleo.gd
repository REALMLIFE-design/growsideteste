class_name RosetaDoOleo
extends RefCounted

const PRECO_ROSETA := 1552
const GORJETA_ROSETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ROSETA)
	comprada = true

static func gorjeta_roseta() -> int:
	return GORJETA_ROSETA if comprada else 0
