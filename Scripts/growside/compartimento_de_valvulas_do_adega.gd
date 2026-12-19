class_name CompartimentoDeValvulasDoAdega
extends RefCounted

## Fatia 3801: Compartimento de Valvulas da Adega, O compartimento de valvulas da adega guardava as valvulas de reposicao..

const PRECO_VALVULAS := 9464
const GORJETA_VALVULAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VALVULAS)
	comprada = true

static func gorjeta_valvulas() -> int:
	return GORJETA_VALVULAS if comprada else 0
