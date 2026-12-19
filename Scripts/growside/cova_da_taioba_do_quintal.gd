class_name CovaDaTaiobaDoQuintal
extends RefCounted

## Fatia 3181: taioba que so da na terra molhada do quintal

const PRECO_COVATAIOBA := 8392
const GORJETA_COVATAIOBA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVATAIOBA)
	comprada = true

static func gorjeta_covataioba() -> int:
	return GORJETA_COVATAIOBA if comprada else 0
