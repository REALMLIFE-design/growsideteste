class_name TorneiraDoBar
extends RefCounted

## Fatia 2658: a torneira do bar que pingava de hora em hora e ninguem tinha coragem de apertar de vez

const PRECO_TORNEIRA := 6823
const GORJETA_TORNEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TORNEIRA)
	comprada = true

static func gorjeta_torneira() -> int:
	return GORJETA_TORNEIRA if comprada else 0
