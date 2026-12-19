class_name RolinhoDoBarrilDoAdego
extends RefCounted

## Fatia 3280: rolinho de borracha que segura a mangueira na bica

const PRECO_ROLINHOBARRIL := 8689
const GORJETA_ROLINHOBARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ROLINHOBARRIL)
	comprada = true

static func gorjeta_rolinhobarril() -> int:
	return GORJETA_ROLINHOBARRIL if comprada else 0
