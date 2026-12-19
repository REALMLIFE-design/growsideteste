class_name PrateleiraDoAdega
extends RefCounted

## Fatia 3701: Prateleira da Adega, A prateleira da adega organizava as garrafas por ano de safra..

const PRECO_GARRAFAS := 9364
const GORJETA_GARRAFAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GARRAFAS)
	comprada = true

static func gorjeta_garrafas() -> int:
	return GORJETA_GARRAFAS if comprada else 0
