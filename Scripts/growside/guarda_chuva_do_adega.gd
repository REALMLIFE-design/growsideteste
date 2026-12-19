class_name GuardaChuvaDoAdega
extends RefCounted

## Fatia 3851: Guarda-Chuva da Adega, O guarda-chuva da adega protegia a entrada nos dias de chuva..

const PRECO_GUARDACHUVA := 9514
const GORJETA_GUARDACHUVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUARDACHUVA)
	comprada = true

static func gorjeta_guardachuva() -> int:
	return GORJETA_GUARDACHUVA if comprada else 0
