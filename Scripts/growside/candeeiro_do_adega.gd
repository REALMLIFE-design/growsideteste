class_name CandeeiroDoAdega
extends RefCounted

## Fatia 3600: Candeeiro da Adega, O candeeiro da adega espalhava uma luz quente sobre as garrafas antigas..

const PRECO_OLEO := 9263
const GORJETA_OLEO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_OLEO)
	comprada = true

static func gorjeta_oleo() -> int:
	return GORJETA_OLEO if comprada else 0
