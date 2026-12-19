class_name BuleDoVinhoDoAdega
extends RefCounted

## Fatia 3434: Bule de vinho, o bule de vinho na adega servia o vinho da casa sem pressa e sem conta na lousa.

const PRECO_BULEVINHO := 9097
const GORJETA_BULEVINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BULEVINHO)
	comprada = true

static func gorjeta_bulevinho() -> int:
	return GORJETA_BULEVINHO if comprada else 0
